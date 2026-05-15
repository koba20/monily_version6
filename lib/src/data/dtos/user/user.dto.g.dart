// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDto _$UserDtoFromJson(Map<String, dynamic> json) => UserDto(
  id: _idFromJson(json['id']),
  email: json['email'] as String?,
  firstName: json['firstName'] as String?,
  middleName: json['middleName'] as String?,
  lastName: json['lastName'] as String?,
  phone: json['phone'] as String?,
  avatarUrl: json['avatarUrl'] as String?,
  dateOfBirth: json['dateOfBirth'] as String?,
  gender: json['gender'] as String?,
  status: $enumDecodeNullable(_$UserProfileStatusEnumEnumMap, json['status']),
  isEmailVerified: json['isEmailVerified'] as bool?,
  isPhoneVerified: json['isPhoneVerified'] as bool?,
  countryIsoCode: json['countryIsoCode'] as String?,
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$UserDtoToJson(UserDto instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'firstName': instance.firstName,
  'middleName': instance.middleName,
  'lastName': instance.lastName,
  'dateOfBirth': instance.dateOfBirth,
  'phone': instance.phone,
  'gender': instance.gender,
  'avatarUrl': instance.avatarUrl,
  'status': _$UserProfileStatusEnumEnumMap[instance.status],
  'countryIsoCode': instance.countryIsoCode,
  'isEmailVerified': instance.isEmailVerified,
  'isPhoneVerified': instance.isPhoneVerified,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};

const _$UserProfileStatusEnumEnumMap = {
  UserProfileStatusEnum.active: 'active',
  UserProfileStatusEnum.inactive: 'inactive',
};
