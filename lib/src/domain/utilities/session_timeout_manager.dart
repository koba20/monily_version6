import 'dart:async' show Timer;
import 'dart:developer' show log;

import 'package:flutter/material.dart';
import 'package:rovvo/src/domain/services/services.dart';

/// Session states for the timeout manager state machine.
enum SessionState {
  /// User is not authenticated - no monitoring active.
  unauthenticated,

  /// User is authenticated and active - monitoring for inactivity.
  active,

  /// Inactivity prompt is visible - waiting for user confirmation or expiry.
  promptVisible,

  /// Session has expired - user must re-authenticate.
  expired,
}

/// Manages user session timeouts based on inactivity and app lifecycle.
///
/// This widget wraps the app and monitors:
/// - Pointer events (touch)
/// - Keyboard events
/// - App lifecycle (paused/resumed)
///
/// When the user is logged in, it starts monitoring and will:
/// 1. Show an inactivity prompt after [inactivityPromptDelay]
/// 2. Force re-authentication after [sessionTimeout] of inactivity
/// 3. Count background time toward the timeout (no pause/resume loophole)
///
/// State machine:
/// - unauthenticated → active (on login)
/// - active → promptVisible (after inactivityPromptDelay)
/// - active → expired (after sessionTimeout without activity)
/// - promptVisible → active (on confirmPrompt)
/// - promptVisible → expired (after sessionTimeout)
/// - any → unauthenticated (on logout)
class SessionTimeoutManager extends StatefulWidget {
  const SessionTimeoutManager({
    required this.child,
    super.key,
    this.activityDebounce = const Duration(seconds: 10),
    this.inactivityPromptDelay = const Duration(minutes: 3),
    this.sessionTimeout = const Duration(minutes: 5),
  }) : assert(
         inactivityPromptDelay < sessionTimeout,
         'inactivityPromptDelay must be less than sessionTimeout',
       );

  final Widget child;

  /// Debounce duration for recording user activity.
  ///
  /// Since tracking every touch event is expensive, activity is only
  /// recorded after this duration has passed since the last recorded activity.
  final Duration activityDebounce;

  /// Duration of inactivity before showing "Are you still here?" prompt.
  final Duration inactivityPromptDelay;

  /// Duration of inactivity (or app backgrounded) before forcing re-auth.
  final Duration sessionTimeout;

  // Static callbacks for external control
  static VoidCallback? _confirmPromptCallback;
  static VoidCallback? _stopMonitoringCallback;
  static VoidCallback? _restartMonitoringCallback;

  /// Called when user confirms they're still here (dismisses prompt).
  ///
  /// Resets inactivity tracking and returns to active state.
  static void confirmPrompt() {
    _confirmPromptCallback?.call();
  }

  /// Stops session monitoring immediately.
  ///
  /// Call this when user logs out to ensure all timers are cancelled
  /// and no session timeout events fire after logout.
  static void stopMonitoring() {
    _stopMonitoringCallback?.call();
  }

  /// Restarts session monitoring after successful re-authentication.
  ///
  /// Call this from auth flows (e.g., PIN verification) when user
  /// successfully re-authenticates to resume inactivity tracking.
  static void restartMonitoring() {
    _restartMonitoringCallback?.call();
  }

  @override
  State<SessionTimeoutManager> createState() => _SessionTimeoutManagerState();
}

class _SessionTimeoutManagerState extends State<SessionTimeoutManager> with WidgetsBindingObserver {
  SessionState _state = SessionState.unauthenticated;

  Timer? _evaluationTimer;
  DateTime? _lastActivity;
  bool _isDebouncing = false;

  bool get _userIsLoggedIn => navigationService.userIsLoggedIn;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // Register static callbacks
    SessionTimeoutManager._confirmPromptCallback = _confirmPrompt;
    SessionTimeoutManager._stopMonitoringCallback = _forceStopMonitoring;
    SessionTimeoutManager._restartMonitoringCallback = _restartMonitoring;

    // Sync with auth state after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncWithAuthState());
  }

  @override
  void dispose() {
    _cancelTimer();
    SessionTimeoutManager._confirmPromptCallback = null;
    SessionTimeoutManager._stopMonitoringCallback = null;
    SessionTimeoutManager._restartMonitoringCallback = null;
    super.dispose();
  }

  /// Syncs internal state with actual auth state.
  ///
  /// Called on init, and should be called when auth state changes externally.
  void _syncWithAuthState() {
    final loggedIn = _userIsLoggedIn;

    if (!loggedIn && _state != SessionState.unauthenticated) {
      _transition(SessionState.unauthenticated);
      _cancelTimer();
      _lastActivity = null;
      _isDebouncing = false;
      log('SessionTimeoutManager: Synced to unauthenticated state');
      return;
    }

    if (loggedIn && _state == SessionState.unauthenticated) {
      _lastActivity = DateTime.now();
      _transition(SessionState.active);
      _evaluate();
      log('SessionTimeoutManager: Synced to active state');
    }
  }

  /// Force stops monitoring - for explicit logout calls.
  void _forceStopMonitoring() {
    _transition(SessionState.unauthenticated);
    _cancelTimer();
    _lastActivity = null;
    _isDebouncing = false;
    log('SessionTimeoutManager: Force stopped monitoring');
  }

  /// Restarts monitoring from scratch after re-authentication.
  void _restartMonitoring() {
    _cancelTimer();
    _lastActivity = DateTime.now();
    _isDebouncing = false;
    _transition(SessionState.active);
    _evaluate();
    log('SessionTimeoutManager: Restarted monitoring');
  }

  void _registerActivity() {
    // Only register activity in active state
    if (_state != SessionState.active) return;

    // Debounce to avoid excessive timer resets
    if (_isDebouncing) return;

    _lastActivity = DateTime.now();
    _isDebouncing = true;

    // Reset debounce after delay
    Future.delayed(widget.activityDebounce, () {
      _isDebouncing = false;
    });

    _evaluate();
  }

  /// Handles keyboard events.
  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    _registerActivity();
    return KeyEventResult.ignored; // Let the event propagate
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch (state) {
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
        _onBackgrounded();
      case AppLifecycleState.resumed:
        _onResumed();
      case AppLifecycleState.detached:
        _forceStopMonitoring();
    }
  }

  void _onBackgrounded() {
    if (_state == SessionState.unauthenticated) return;

    // Cancel timer while backgrounded - we'll re-evaluate on resume
    // The _lastActivity timestamp is preserved, so background time counts
    _cancelTimer();
    log('SessionTimeoutManager: Backgrounded - timer paused, inactivity continues');
  }

  void _onResumed() {
    if (_state == SessionState.unauthenticated) return;

    // Re-evaluate immediately - background time has been counting
    // against _lastActivity since we preserved it
    _evaluate();
    log('SessionTimeoutManager: Resumed - re-evaluating');
  }

  void _confirmPrompt() {
    if (_state != SessionState.promptVisible) {
      log('SessionTimeoutManager: confirmPrompt called but state is $_state');
      return;
    }

    _lastActivity = DateTime.now();
    _isDebouncing = false;
    _transition(SessionState.active);
    _evaluate();
    log('SessionTimeoutManager: Prompt confirmed - back to active');
  }

  void _evaluate() {
    log('SessionTimeoutManager: Evaluating session...');
    if (_state == SessionState.unauthenticated) return;
    if (_lastActivity == null) return;

    final now = DateTime.now();
    final inactivity = now.difference(_lastActivity!);

    // Check for session expiry first
    if (inactivity >= widget.sessionTimeout) {
      _transition(SessionState.expired);
      _cancelTimer();
      log('SessionTimeoutManager: Session expired after ${inactivity.inSeconds}s inactivity');
      // sessionFlowCoordinator.handleSessionTimeout(SessionTimeoutType.userInactivityTimeout);
      return;
    }

    // Check if prompt should be shown (only if not already visible)
    if (inactivity >= widget.inactivityPromptDelay && _state == SessionState.active) {
      _transition(SessionState.promptVisible);
      log('SessionTimeoutManager: Showing prompt after ${inactivity.inSeconds}s inactivity');
      // sessionFlowCoordinator.handleSessionTimeout(SessionTimeoutType.inactivityPromptTimeout);
    }

    // Schedule next evaluation
    _scheduleNextCheck(inactivity);
  }

  void _scheduleNextCheck(Duration inactivity) {
    final timeToExpire = widget.sessionTimeout - inactivity;

    Duration nextCheck;

    if (_state == SessionState.promptVisible) {
      // Only care about expiry when prompt is visible
      nextCheck = timeToExpire;
    } else {
      // In active state, check for both prompt and expiry
      final timeToPrompt = widget.inactivityPromptDelay - inactivity;
      nextCheck = timeToPrompt < timeToExpire ? timeToPrompt : timeToExpire;
    }

    // Ensure non-negative duration
    if (nextCheck.isNegative) {
      nextCheck = Duration.zero;
    }

    _cancelTimer();
    _evaluationTimer = Timer(nextCheck, _evaluate);
    log('SessionTimeoutManager: Next check in ${nextCheck.inSeconds}s');
  }

  void _transition(SessionState newState) {
    if (_state == newState) return;
    log('SessionTimeoutManager: $_state → $newState');
    _state = newState;
  }

  void _cancelTimer() {
    _evaluationTimer?.cancel();
    _evaluationTimer = null;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      onKeyEvent: _onKeyEvent,
      child: Listener(
        onPointerDown: (_) => _registerActivity(),
        onPointerMove: (_) => _registerActivity(),
        onPointerSignal: (_) => _registerActivity(),
        child: widget.child,
      ),
    );
  }
}
