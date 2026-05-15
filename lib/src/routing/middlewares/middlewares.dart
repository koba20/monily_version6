import 'package:get/get.dart';

export 'auth.middleware.dart';

/// Base middleware class for route guards.
abstract class RouteMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;
}
