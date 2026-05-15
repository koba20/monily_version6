/// Enum representing the state of a view.
enum ViewState {
  /// View is not doing any work
  idle,

  /// View is performing an async operation
  busy,

  /// View encountered an error
  error,
}

extension ViewStateExtension on ViewState {
  bool get isBusy => this == ViewState.busy;
  bool get isIdle => this == ViewState.idle;
  bool get isError => this == ViewState.error;
}
