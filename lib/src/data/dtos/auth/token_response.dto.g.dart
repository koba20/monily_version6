// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_response.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TokenResponseDto _$TokenResponseDtoFromJson(Map<String, dynamic> json) => TokenResponseDto(
  expiresIn: json['expiresIn'] as num?,
  accessToken: json['accessToken'] as String?,
  refreshToken: json['refreshToken'] as String?,
);

Map<String, dynamic> _$TokenResponseDtoToJson(TokenResponseDto instance) => <String, dynamic>{
  'expiresIn': instance.expiresIn,
  'accessToken': instance.accessToken,
  'refreshToken': instance.refreshToken,
};
