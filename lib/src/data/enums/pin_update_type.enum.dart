enum PinUpdateTypeEnum {
  reset,
  setup,
  change
  ;

  bool get isReset => this == PinUpdateTypeEnum.reset;
  bool get isSetup => this == PinUpdateTypeEnum.setup;
  bool get isChange => this == PinUpdateTypeEnum.change;
}
