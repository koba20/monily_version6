import 'package:json_annotation/json_annotation.dart';

/// Enum representing the status of a user profile.
@JsonEnum(fieldRename: FieldRename.snake)
enum UserProfileStatusEnum {
  active,
  inactive,
  ;

  bool get isActive => this == active;
  bool get isInactive => this == inactive;
}
