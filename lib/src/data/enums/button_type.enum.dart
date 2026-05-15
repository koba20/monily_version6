/// Button type variants for ButtonUi widget.
enum ButtonType {
  primary,
  secondaryColor,
  secondaryGray,
  tertiaryColor,
  tertiaryGray
  ;

  bool get isPrimary => this == ButtonType.primary;
  bool get isSecondaryGray => this == ButtonType.secondaryGray;
  bool get isSecondaryColor => this == ButtonType.secondaryColor;
  bool get isTertiaryColor => this == ButtonType.tertiaryColor;
  bool get isTertiaryGray => this == ButtonType.tertiaryGray;

  bool get isSecondary => isSecondaryGray || isSecondaryColor;
  bool get isTertiary => isTertiaryColor || isTertiaryGray;
}
