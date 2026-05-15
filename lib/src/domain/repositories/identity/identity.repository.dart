import 'dart:async' show Future;

import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';
import 'package:rovvo/src/data/data_sources/remote/api_service.dart';
import 'package:rovvo/src/data/data_sources/remote/exceptions/custom_exception.dart';
import 'package:rovvo/src/data/data_sources/remote/providers/dio_service_provider.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/utilities/env_variables.util.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;

final identityRepositoryProvider = IdentityRepository();

class IdentityRepository {
  IdentityRepository({
    ApiService? apiService,
    KeyValueStorageService? keyValueStorageService,
  }) : _apiService =
           apiService ??
           ApiService(
             // need to be another dio instance to avoid locks on refresh token
             DioServiceProviderFactory.create(
               baseUrl: '${AppEnvVariables.apiBaseUrl}/v${AppEnvVariables.apiVersion}',
               enableCaching: false,
             ),
           ),
       _keyValueStorageService = keyValueStorageService ?? Get.find<KeyValueStorageService>();

  final ApiService _apiService;
  final KeyValueStorageService _keyValueStorageService;

  // For social logins (Google, Apple).
  Future<void> getTokenViaIdToken({
    required LoginTypeEnum loginType,
    required String loginToken,
  }) async {
    try {
      final bodyFields = <String, dynamic>{
        'loginType': loginType.name,
        'loginToken': loginToken,
      };

      // get token
      // this serialization/deserialization is just to ensure proper conversion before caching it
      final token = await _apiService.sendData<TokenResponseDto>(
        endpoint: '/auth/login',
        data: bodyFields,
        requiresAccessToken: false,
        converter: (response) {
          return TokenResponseDto.fromJson(
            response.data as JSON? ?? {},
          );
        },
      );

      //persist token
      await _keyValueStorageService.saveAuthToken(
        token,
      );

      return;
    } on CustomException {
      rethrow;
    } on Exception catch (ex) {
      throw CustomException.fromDioException(ex);
    } catch (e) {
      rethrow;
    }
  }

  Future<TokenResponseDto?> refreshToken() async {
    try {
      final tokenDto = _keyValueStorageService.getAuthToken();

      if (tokenDto == null || (tokenDto.refreshToken?.isEmpty ?? true)) {
        throw CustomException(
          // TODO(Nino): add this
        );
      } else {
        final token = await _apiService.sendData<TokenResponseDto>(
          endpoint: '/auth/refresh',
          data: {
            'refreshToken': tokenDto.refreshToken,
          },
          requiresAccessToken: false,
          converter: (response) {
            return TokenResponseDto.fromJson(
              response.data as JSON? ?? {},
            );
          },
        );

        await _keyValueStorageService.saveAuthToken(token);

        return token;
      }
    } on CustomException {
      rethrow;
    } on Exception catch (ex) {
      throw CustomException.fromDioException(ex);
    } catch (e) {
      rethrow;
    }
  }

  Future<DatalessDto> validateEmailForAuth(String email) async {
    return _apiService.getDocumentData<DatalessDto>(
      endpoint: '/auth/users/$email/exists',
      requiresAccessToken: false,
      converter: (baseDto) => DatalessDto.fromJson(
        baseDto.toJson(),
      ),
    );
  }
}
