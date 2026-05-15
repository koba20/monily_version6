// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_password_request.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetPasswordRequestDto _$ResetPasswordRequestDtoFromJson(
  Map<String, dynamic> json,
) => ResetPasswordRequestDto(
  email: json['email'] as String,
  resetSessionId: json['resetSessionId'] as String,
  password: json['password'] as String,
);

Map<String, dynamic> _$ResetPasswordRequestDtoToJson(
  ResetPasswordRequestDto instance,
) => <String, dynamic>{
  'email': instance.email,
  'resetSessionId': instance.resetSessionId,
  'password': instance.password,
};
