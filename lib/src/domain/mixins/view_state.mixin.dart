import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/view_state.enum.dart';

/// Mixin that adds view state management to GetxController.
mixin ViewStateMixin on GetxController {
  final _viewState = ViewState.idle.obs;

  /// Current view state.
  ViewState get viewState => _viewState.value;

  /// Set the view state.
  set viewState(ViewState state) {
    _viewState.value = state;
    update(['view-state']);
  }

  /// Check if view is busy.
  bool get isBusy => viewState.isBusy;

  /// Check if view is idle.
  bool get isIdle => viewState.isIdle;

  /// Set view state to busy.
  void setBusy() => viewState = ViewState.busy;

  /// Set view state to idle.
  void setIdle() => viewState = ViewState.idle;

  /// Set view state to error.
  void setError() => viewState = ViewState.error;
}
