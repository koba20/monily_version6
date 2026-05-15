import 'package:json_annotation/json_annotation.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart';

part 'register_request.dto.g.dart';

/// DTO for user registration request (V2).
@JsonSerializable(explicitToJson: true)
class RegisterRequestDto {
  const RegisterRequestDto({
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.email,
    required this.password,
    required this.dateOfBirth,
    required this.country,
    required this.countryIsoCode,
  });

  factory RegisterRequestDto.fromJson(JSON json) => _$RegisterRequestDtoFromJson(json);

  final String firstName;

  final String lastName;

  /// User gender: 'male' or 'female'.
  final String gender;

  final String email;

  /// Password (min 8 chars, 1 uppercase, 1 lowercase, 1 digit, 1 special char).
  final String password;

  /// Date of birth in 'YYYY-MM-DD' format.
  final String dateOfBirth;

  /// Country name (e.g., 'Nigeria').
  final String country;

  /// Country ISO code (2 characters, e.g., 'NG').
  final String countryIsoCode;

  JSON toJson() => _$RegisterRequestDtoToJson(this);
}
