
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../constants/app_const.dart';
import '../di/providers.dart';

class ApiClient {
  final Dio _dio;
  final Ref ref;

  ApiClient(this.ref)
      : _dio = Dio(BaseOptions(
    baseUrl: AppConst.BASE_URL,
    contentType: 'application/json',
  )) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final authLocal = ref.read(authLocalSourceProvider);
          final token = await authLocal.getToken();

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          options.headers['x-api-key'] = AppConst.REQ_RES_API_ID;

          return handler.next(options);
        },
      ),
    );

    if (!kReleaseMode) {
      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: false,
          responseBody: true,
          maxWidth: 180,
        ),
      );
    }

  }

  Future<Map<String, dynamic>> post(String path, {Map<String, dynamic>? data}) async {
    final response = await _dio.post(path, data: data);
    return response.data;
  }

  Future<Map<String, dynamic>> get(String path) async {
    final response = await _dio.get(path);
    return response.data;
  }
}


