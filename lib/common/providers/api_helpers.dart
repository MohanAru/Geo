import 'dart:convert';
import 'dart:io';
import 'package:geolocationpro/constants/api_constants.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as path;

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/providers/dio_provider.dart';
import 'package:geolocationpro/services/exceptions.dart';
import 'package:geolocationpro/utils/loggers/loggers.dart';

final authApiHelperProvider = Provider<ApiHelper>((ref) {
  print("⚡ authApiHelperProvider created");

  final dio = ref.read(dioProvider(ApiConstants.authServiceBaseUrl));
  return ApiHelper(dio, ref);
});

// final questionApiHelperProvider = Provider<ApiHelper>((ref) {
//   final dio = ref.read(dioProvider(ApiConstants.questionServiceBaseUrl));
//   return ApiHelper(dio, ref);
// });
//
// final subscriberApiHelperProvider = Provider<ApiHelper>((ref) {
//   final dio = ref.read(dioProvider(ApiConstants.subscriberServiceBaseUrl));
//   return ApiHelper(dio, ref);
// });

class ApiHelper {
  final Dio dio;
  Ref ref;
  ApiHelper(this.dio, this.ref);

  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  Future<Response> get(String endpoint, {Options? options}) async {
    try {
      final response = await dio.get(
        endpoint,
        options: options ?? Options(headers: headers),
      );
      logger.info("responseeee :: $response");
      return response;
    } on DioError catch (e) {
      if (e.response?.statusCode == 401) {
        //print("inside the get");
      }
      logger.error("error response");
      throw DataException.fromDioError(e);
    }
  }

  Future<Response> post(String endpoint, Object? body) async {
    try {
      print('in the post');
      logger.info("Body  inside post: ${json.encode(body)}");
      final response = await dio.post(
        endpoint,
        data: body,
        options: Options(headers: headers),
      );
      return response;
    } on DioError catch (e, sT) {
      logger.error("DioError occurred in POST:");
      print("DioError.message: ${e.message}");
      print("DioError.response: ${e.response}");
      print("DioError.error: ${e.error}");
      print("Stack trace: $sT");
      if (e.response?.statusCode == 401) {
        // print("inside the post");
      }
      throw DataException.fromDioError(e);
    }
  }

  // Future<Response> post(String endpoint, Object? body) async {
  //   try {
  //     logger.info("Body inside post: ${json.encode(body)}");
  //     final response = await dio.post(endpoint,
  //         data: body, options: Options(headers: headers));
  //     return response;
  //   } on DioError catch (e, sT) {
  //     logger.error("DioError occurred in POST:");
  //     print("DioError.message: ${e.message}");
  //     print("DioError.response: ${e.response}");
  //     print("DioError.error: ${e.error}");
  //     print("Stack trace: $sT");
  //
  //     throw DataException.fromDioError(e);
  //   }
  // }

  Future<Response> put(String endpoint, Object? body) async {
    try {
      logger.info("Body : ${json.encode(body)}");
      final response = await dio.put(
        endpoint,
        data: body,
        options: Options(headers: headers),
      );
      return response;
    } on DioError catch (e) {
      if (e.response?.statusCode == 401) {}
      throw DataException.fromDioError(e);
    }
  }

  Future<Response> delete(String endpoint) async {
    try {
      final response = await dio.delete(endpoint);
      return response;
    } on DioError catch (e) {
      if (e.response?.statusCode == 401) {}
      throw DataException.fromDioError(e);
    }
  }
}
