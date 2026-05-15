import 'package:json_annotation/json_annotation.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart';

part 'user.dto.g.dart';

/// User data transfer object.
@JsonSerializable(explicitToJson: true)
class UserDto {
  UserDto({
    this.id,
    this.email,
    this.firstName,
    this.middleName,
    this.lastName,
    this.phone,
    this.avatarUrl,
    this.dateOfBirth,
    this.gender,
    this.status,
    this.isEmailVerified,
    this.isPhoneVerified,
    this.countryIsoCode,
    this.createdAt,
    this.updatedAt,
  });

  factory UserDto.fromJson(JSON json) => _$UserDtoFromJson(json);

  @JsonKey(fromJson: _idFromJson)
  final String? id;
  final String? email;
  final String? firstName;
  final String? middleName;
  final String? lastName;
  final String? dateOfBirth;
  final String? phone;
  final String? gender;
  final String? avatarUrl;
  final UserProfileStatusEnum? status;
  final String? countryIsoCode;
  final bool? isEmailVerified;
  final bool? isPhoneVerified;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  JSON toJson() => _$UserDtoToJson(this);

  String get fullName => '${firstName ?? ''} ${lastName ?? ''}'.trim();

  bool get isSouthAfrican => countryIsoCode?.toUpperCase() == 'ZA';
  bool get isNigerian => countryIsoCode?.toUpperCase() == 'NG';
  bool get isKenyan => countryIsoCode?.toUpperCase() == 'KE';
  bool get isGhanian => countryIsoCode?.toUpperCase() == 'GH';

  UserDto copyWith({
    String? id,
    String? email,
    String? firstName,
    String? middleName,
    String? dateOfBirth,
    String? gender,
    String? lastName,
    String? countryIsoCode,
    String? phone,
    String? avatarUrl,
    UserProfileStatusEnum? status,
    bool? isEmailVerified,
    bool? isPhoneVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserDto(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      middleName: middleName ?? this.middleName,
      lastName: lastName ?? this.lastName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      phone: phone ?? this.phone,
      countryIsoCode: countryIsoCode ?? this.countryIsoCode,
      gender: gender ?? this.gender,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      status: status ?? this.status,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

String? _idFromJson(dynamic value) => value?.toString();
