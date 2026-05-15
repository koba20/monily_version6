import 'package:rovvo/src/presentation/resources/res.dart';

enum AlertType { success, info, warning, failed }

extension AlertTypeX on AlertType {
  bool get isSuccess => this == AlertType.success;
  bool get isFailure => this == AlertType.failed;

  String get icon => switch (this) {
    AlertType.success => AppIcons.check,
    AlertType.info => AppIcons.infoCircle,
    AlertType.warning => AppIcons.warning,
    AlertType.failed => AppIcons.close,
  };
}
