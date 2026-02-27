import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/providers/shared_preference/shared_preference_provider.dart';

import 'package:pretty_dio_logger/pretty_dio_logger.dart';

final dioProvider = Provider.family<Dio, String>((ref, baseUrl) {
  print("⚡ dioProvider created with baseUrl: $baseUrl");

  final shareprehelper = ref.read(sharedUtilityProvider);

  var options = BaseOptions(
    baseUrl: baseUrl,
    responseType: ResponseType.json,
    receiveDataWhenStatusError: true,
    headers: {"Accept": "application/json"},
    validateStatus: (status) => true,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    sendTimeout: const Duration(seconds: 10),
  );

  final dio = Dio(options);

  // dio.interceptors.add(InterceptorsWrapper(
  //   onRequest: (options, handler) async {
  //     // ✅ read from already injected SharedUtility, not via ref
  //     final token = shareprehelper.getToken();
  //     if (token.isNotEmpty) {
  //       options.headers['Authorization'] = 'Bearer $token';
  //     }
  //     print("🚀 Sending request => ${options.method} ${options.uri}");
  //     print("🚀 Headers: ${options.headers}");
  //     print("🚀 Data: ${options.data}");
  //     return handler.next(options);
  //   },
  //   onResponse: (response, handler) {
  //     if (response.statusCode == 401) {
  //       print("Error in dio provider 401");
  //     }
  //     return handler.next(response);
  //   },
  //   onError: (DioError e, handler) async {
  //     print('Dio error: ${e.message}');
  //     print("Error Response Data: ${e.response?.data}");
  //     print('Status Code: ${e.response?.statusCode}');
  //     return handler.next(e);
  //   },
  // ));

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        // ✅ read from already injected SharedUtility, not via ref
        final token = shareprehelper.getToken();
        final tenantId = shareprehelper.getTenantId();

        if (token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }

        if (tenantId.isNotEmpty) {
          options.headers['X-Tenant-ID'] = tenantId;
        }

        print("🚀 Sending request => ${options.method} ${options.uri}");
        print("🚀 Headers: ${options.headers}");
        print("🚀 Data: ${options.data}");

        return handler.next(options);
      },
      onResponse: (response, handler) {
        if (response.statusCode == 401) {
          print("Error in dio provider 401");
        }
        return handler.next(response);
      },
      onError: (DioError e, handler) async {
        print('Dio error: ${e.message}');
        print("Error Response Data: ${e.response?.data}");
        print('Status Code: ${e.response?.statusCode}');
        return handler.next(e);
      },
    ),
  );

  dio.interceptors.add(
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
    ),
  );

  return dio;
});
