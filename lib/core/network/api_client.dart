import 'package:dio/dio.dart';

import '../config/app_config.dart';

final apiClientProvider = DioProvider();

class DioProvider {
  DioProvider()
      : client = Dio(
          BaseOptions(
            baseUrl: AppConfig.apiBaseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            headers: <String, String>{'Content-Type': 'application/json'},
          ),
        );

  final Dio client;
}
