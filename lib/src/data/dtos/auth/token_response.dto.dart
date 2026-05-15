import 'package:json_annotation/json_annotation.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart';

part 'token_response.dto.g.dart';

/// DTO for authentication token responses (V2).
///
/// Used for login, registration verification, and token refresh.
@JsonSerializable(explicitToJson: true)
class TokenResponseDto {
  const TokenResponseDto({
    this.expiresIn,
    this.accessToken,
    this.refreshToken,
  });

  factory TokenResponseDto.fromJson(JSON json) => _$TokenResponseDtoFromJson(json);

  /// Time in seconds until the access token expires.
  final num? expiresIn;

  /// JWT access token.
  final String? accessToken;

  /// JWT refresh token.
  final String? refreshToken;

  JSON toJson() => _$TokenResponseDtoToJson(this);
}
