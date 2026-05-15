enum PasswordUpdateTypeEnum {
  reset,
  setup, // will never happen
  change
  ;

  bool get isReset => this == PasswordUpdateTypeEnum.reset;
  bool get isSetup => this == PasswordUpdateTypeEnum.setup;
  bool get isChange => this == PasswordUpdateTypeEnum.change;
}
