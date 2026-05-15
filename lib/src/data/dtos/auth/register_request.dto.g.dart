// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterRequestDto _$RegisterRequestDtoFromJson(Map<String, dynamic> json) => RegisterRequestDto(
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  gender: json['gender'] as String,
  email: json['email'] as String,
  password: json['password'] as String,
  dateOfBirth: json['dateOfBirth'] as String,
  country: json['country'] as String,
  countryIsoCode: json['countryIsoCode'] as String,
);

Map<String, dynamic> _$RegisterRequestDtoToJson(RegisterRequestDto instance) => <String, dynamic>{
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'gender': instance.gender,
  'email': instance.email,
  'password': instance.password,
  'dateOfBirth': instance.dateOfBirth,
  'country': instance.country,
  'countryIsoCode': instance.countryIsoCode,
};
