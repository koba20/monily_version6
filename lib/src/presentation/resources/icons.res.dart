/// SVG icon asset paths.
abstract class AppIcons {
  static const String leftArrow = 'assets/svg/arrow_left.svg';
  static const String downArrow = 'assets/svg/arrow_down.svg';
  static const String rightArrow = 'assets/svg/arrow_right.svg';
  static const String upRightArrow = 'assets/svg/arrow_up_right.svg';
  static const String close = 'assets/svg/x_close.svg';
  static const String closeCircleIcon = 'assets/svg/close_circle.svg';
  static const String headPhones = 'assets/svg/headphones.svg';
  static const String check = 'assets/svg/check.svg';
  static const String copy = 'assets/svg/copy.svg';
  static const String clockArms = 'assets/svg/clock_arms.svg';
  static const String view = 'assets/svg/view.svg';
  static const String viewOff = 'assets/svg/view_off.svg';
  static const String shieldTick = 'assets/svg/shield_tick.svg';
  static const String search = 'assets/svg/search.svg';
  static const String blankCalendar = 'assets/svg/blank_calendar.svg';
  static const String backspace = 'assets/svg/backspace.svg';
  static const String faceId = 'assets/svg/face_id.svg';
  static const String fingerprint = 'assets/svg/fingerprint.svg';
  static const String cards = 'assets/svg/cards.svg';
  static const String bell = 'assets/svg/bell.svg';
  static const String user = 'assets/svg/user.svg';
  static const String add = 'assets/svg/add.svg';
  static const String dotsHorizontal = 'assets/svg/dots_horizontal.svg';
  static const String swap = 'assets/svg/swap.svg';
  static const String dollarCurrencyCircle = 'assets/svg/dollar_currency_circle.svg';
  static const String camera = 'assets/svg/camera.svg';
  static const String image = 'assets/svg/image.svg';
  static const String editUser = 'assets/svg/user_edit.svg';
  static const String userGroup = 'assets/svg/user_group.svg';
  static const String passcode = 'assets/svg/passcode.svg';
  static const String phone = 'assets/svg/phone.svg';
  static const String lock = 'assets/svg/lock.svg';
  static const String dollarShield = 'assets/svg/shield_dollar.svg';
  static const String sliders = 'assets/svg/sliders.svg';
  static const String speedometer = 'assets/svg/speedometer.svg';
  static const String checkFile = 'assets/svg/file_check.svg';
  static const String shieldFile = 'assets/svg/file_shield.svg';
  static const String scales = 'assets/svg/scales.svg';
  static const String exit = 'assets/svg/exit.svg';
  static const String hearts = 'assets/svg/hearts.svg';
  static const String trash = 'assets/svg/trash.svg';
  static const String edit = 'assets/svg/edit.svg';
  static const String facebook = 'assets/svg/facebook_logo.svg';
  static const String instagram = 'assets/svg/instagram_logo.svg';
  static const String linkedin = 'assets/svg/linkedin_logo.svg';
  static const String twitter = 'assets/svg/x_logo.svg';
  static const String chatBubbles = 'assets/svg/chat_bubbles.svg';
  static const String mail = 'assets/svg/mail.svg';
  static const String messageQuestionCircle = 'assets/svg/message_question_circle.svg';
  static const String globe = 'assets/svg/globe.svg';
  static const String outgoingCall = 'assets/svg/call_outgoing.svg';
  static const String sun = 'assets/svg/sun.svg';
  static const String moon = 'assets/svg/moon.svg';
  static const String settings = 'assets/svg/settings.svg';
  static const String checkVerified = 'assets/svg/check_verified.svg';
  static const String percent = 'assets/svg/percent.svg';
  static const String infoCircle = 'assets/svg/info_circle.svg';
  static const String warning = 'assets/svg/warning.svg';
  static const String infoOctagon = 'assets/svg/info_octagon.svg';

  static String currencyIcon(String isoCode) => isoCode.isEmpty
      ? 'assets/svg/countries/NG.svg'
      : 'assets/svg/countries/${isoCode.substring(0, 2).toUpperCase()}.svg';
}
