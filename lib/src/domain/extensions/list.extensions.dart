extension ListExt<T> on List<T> {
  T loop(int index) => this[index % length];
  bool isLast(int index) => length == (index + 1);
  T? nullableSafeAccess(int index) => index < length ? this[index] : null;
}
