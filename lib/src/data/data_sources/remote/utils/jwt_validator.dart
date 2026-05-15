import 'package:jwt_decoder/jwt_decoder.dart';

bool tokenHasExpired(String? token) {
  if (token == null) return true;
  try {
    return JwtDecoder.isExpired(token);
  } catch (_) {
    return true;
  }
}
