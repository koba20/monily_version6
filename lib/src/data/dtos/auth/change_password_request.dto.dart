import 'package:json_annotation/json_annotation.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart';

part 'change_password_request.dto.g.dart';

/// DTO for changing password (authenticated, V2).
@JsonSerializable(explicitToJson: true)
class ChangePasswordRequestDto {
  const ChangePasswordRequestDto({
    required this.currentPassword,
    required this.newPassword,
  });

  factory ChangePasswordRequestDto.fromJson(JSON json) => _$ChangePasswordRequestDtoFromJson(json);

  final String currentPassword;

  /// New password (min 8 chars, 1 uppercase, 1 lowercase, 1 digit, 1 special char).
  final String newPassword;

  JSON toJson() => _$ChangePasswordRequestDtoToJson(this);
}
