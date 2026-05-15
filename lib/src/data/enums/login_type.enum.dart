enum LoginTypeEnum { email, google, apple }

extension LoginTypeEnumX on LoginTypeEnum {
  bool get isEmail => this == LoginTypeEnum.email;
  bool get isGoogle => this == LoginTypeEnum.google;
  bool get isApple => this == LoginTypeEnum.apple;
}
