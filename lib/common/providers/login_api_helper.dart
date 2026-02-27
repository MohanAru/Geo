// import 'package:dio/dio.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:geolocationpro/constants/api_constants.dart';
// import 'package:geolocationpro/utils/loggers/loggers.dart';
//
// class LoginApiHelper {
//   final Dio _dio;
//
//   LoginApiHelper(String baseUrl)
//       : _dio = Dio(BaseOptions(
//     baseUrl: baseUrl,
//     headers: {
//       'Content-Type': 'application/json',
//     },
//   ));
//
//   Future<Response> post(String path, {dynamic data}) async {
//     return await _dio.post(path, data: data);
//   }
//
//
// }
//
//
//
// final loginApiHelperProvider = Provider<LoginApiHelper>((ref) {
//   final baseUrl = ApiConstants.authServiceBaseUrl;
//   return LoginApiHelper(baseUrl);
// });
