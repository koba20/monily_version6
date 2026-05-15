enum VerifyEmailUseCaseEnum {
  accountSetup,
  resetPassword,
  resetPin
  ;

  bool get isResetPassword => this == VerifyEmailUseCaseEnum.resetPassword;
  bool get isAccountSetup => this == VerifyEmailUseCaseEnum.accountSetup;
  bool get isResetPin => this == VerifyEmailUseCaseEnum.resetPin;
}
