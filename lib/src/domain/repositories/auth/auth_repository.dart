import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';
import 'package:rovvo/src/data/data_sources/remote/api_service.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart';

/// Global auth repository instance.
final authRepositoryProvider = AuthRepository();

/// Repository for authentication-related API calls (V2).
class AuthRepository {
  AuthRepository({
    ApiService? apiService,
    KeyValueStorageService? keyValueStorageService,
  }) : _apiService = apiService ?? Get.find<ApiService>(),
       _keyValueStorageService = keyValueStorageService ?? Get.find<KeyValueStorageService>();

  final ApiService _apiService;
  final KeyValueStorageService _keyValueStorageService;

  // ==================== Registration ====================

  /// Register a new user.
  ///
  /// Sends a 6-digit OTP to the provided email for verification.
  Future<String?> register({required RegisterRequestDto request}) async {
    return _apiService.sendData<String?>(
      endpoint: '/auth/register',
      data: request.toJson(),
      requiresAccessToken: false,
      converter: (response) {
        final sessionId = (response.data as JSON? ?? {})['sessionId'] as String?;
        return sessionId;
      },
    );
  }

  /// Verify email and complete registration using the 6-digit OTP.
  ///
  /// Creates the user account and returns authentication tokens.
  Future<TokenResponseDto> verifyRegistration({
    required String email,
    required String token,
    required String sessionId,
  }) async {
    return _apiService.sendData<TokenResponseDto>(
      endpoint: '/auth/register/verify',
      data: {
        'email': email,
        'token': token,
        'sessionId': sessionId,
      },
      requiresAccessToken: false,
      converter: (response) {
        return TokenResponseDto.fromJson(
          response.data as JSON? ?? {},
        );
      },
    );
  }

  /// Resend OTP for email verification.
  ///
  /// Rate limited to 3 requests per 10 minutes.
  Future<DatalessDto> resendRegistrationOtp({
    required String email,
    required String sessionId,
  }) async {
    return _apiService.sendData<DatalessDto>(
      endpoint: '/auth/register/resend-otp',
      data: {
        'email': email,
        'sessionId': sessionId,
      },
      requiresAccessToken: false,
      converter: (response) {
        return DatalessDto.fromJson(
          response.toJson(),
        );
      },
    );
  }

  // ==================== Login & Logout ====================

  /// Login with email and password.
  ///
  /// Returns user profile and JWT tokens.
  Future<(TokenResponseDto, UserDto)> login({
    required String email,
    required String password,
  }) async {
    return _apiService.sendData<(TokenResponseDto, UserDto)>(
      endpoint: '/auth/login',
      data: {
        'email': email,
        'password': password,
      },
      requiresAccessToken: false,
      converter: (response) {
        final data = response.data as JSON? ?? {};

        return (
          TokenResponseDto(
            accessToken: data['accessToken'] as String?,
            refreshToken: data['refreshToken'] as String?,
          ),
          UserDto.fromJson(
            data['user'] as JSON? ?? {},
          ),
        );
      },
    );
  }

  /// Logout user by invalidating their current access token.
  Future<DatalessDto> logout() async {
    return _apiService.sendData<DatalessDto>(
      endpoint: '/auth/logout',
      converter: (response) {
        return DatalessDto.fromJson(
          response.toJson(),
        );
      },
    );
  }

  // ==================== Password Management ====================

  /// Request a password reset code to be sent to the email address.
  ///
  /// A 6-digit code will be sent if the email exists.
  Future<String?> forgotPassword({required String email}) async {
    return _apiService.sendData<String?>(
      endpoint: '/auth/forgot-password',
      data: {
        'email': email,
      },
      requiresAccessToken: false,
      converter: (response) {
        final resetSessionId = (response.data as JSON? ?? {})['resetSessionId'] as String?;
        return resetSessionId;
      },
    );
  }

  /// Verify the 6-digit OTP sent to the email for password reset.
  Future<DatalessDto> verifyForgotPasswordOtp({
    required String email,
    required String token,
    required String sessionId,
  }) async {
    return _apiService.sendData<DatalessDto>(
      endpoint: '/auth/forgot-password/verify',
      data: {
        'email': email,
        'token': token,
        'resetSessionId': sessionId,
      },
      converter: (response) {
        return DatalessDto.fromJson(
          response.toJson(),
        );
      },
      requiresAccessToken: false,
    );
  }

  /// Reset password using the 6-digit code sent to email.
  ///
  /// The code expires in 10 minutes.
  Future<DatalessDto> resetPassword({required ResetPasswordRequestDto request}) async {
    return _apiService.sendData<DatalessDto>(
      endpoint: '/auth/reset-password',
      data: request.toJson(),
      requiresAccessToken: false,
      converter: (response) {
        return DatalessDto.fromJson(
          response.toJson(),
        );
      },
    );
  }

  /// Change password for authenticated user.
  ///
  /// Requires current password for verification.
  Future<DatalessDto> changePassword({required ChangePasswordRequestDto request}) async {
    return _apiService.sendData<DatalessDto>(
      endpoint: '/auth/change-password',
      data: request.toJson(),
      converter: (response) {
        return DatalessDto.fromJson(
          response.toJson(),
        );
      },
    );
  }

  // ==================== Profile ====================

  /// Get the profile information of the authenticated user.
  ///
  /// Saves the user data locally for quick access and offline support.
  Future<UserDto> getProfile() async {
    return _apiService.getDocumentData<UserDto>(
      endpoint: '/auth/profile',
      converter: (response) {
        final user = UserDto.fromJson(response.data as JSON);

        // save user at this point
        _keyValueStorageService.cacheLocalUser(user);

        return UserDto.fromJson(response.data as JSON);
      },
    );
  }
}
