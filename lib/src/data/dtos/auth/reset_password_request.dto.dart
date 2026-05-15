import 'package:json_annotation/json_annotation.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart';

part 'reset_password_request.dto.g.dart';

/// DTO for resetting password with OTP (V2).
@JsonSerializable(explicitToJson: true)
class ResetPasswordRequestDto {
  const ResetPasswordRequestDto({
    required this.email,
    required this.resetSessionId,
    required this.password,
  });

  factory ResetPasswordRequestDto.fromJson(JSON json) => _$ResetPasswordRequestDtoFromJson(json);

  final String email;

  final String resetSessionId;

  /// New password (min 8 chars, 1 uppercase, 1 lowercase, 1 digit, 1 special char).
  final String password;

  JSON toJson() => _$ResetPasswordRequestDtoToJson(this);
}
