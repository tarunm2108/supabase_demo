import 'dart:convert';
import 'dart:io';

import 'package:supabase_demo/app_const/app_config.dart';
import 'package:supabase_demo/app_const/app_strings.dart';
import 'package:supabase_demo/services/supabase_helper.dart';
import 'package:supabase_demo/utils/logger.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();

  static ApiService get instance => _instance;

  final Dio _dio = Dio();
  static const connectionTimeOut = Duration(seconds: 10);
  static const receiveTimeOut = Duration(seconds: 30);

  ApiService._internal() {
    if (!kIsWeb) {
      _dio.httpClientAdapter = IOHttpClientAdapter(
        createHttpClient: () {
          final HttpClient client = HttpClient(
            context: SecurityContext(withTrustedRoots: false),
          );
          client.badCertificateCallback =
              ((X509Certificate cert, String host, int port) => true);
          return client;
        },
      );
    }
    _dio.options.baseUrl = AppConfig.instance.baseUrl;
    _dio.options.connectTimeout = connectionTimeOut;
    _dio.options.receiveTimeout = receiveTimeOut;
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          Logger.instance.printLog(
            "${options.method.toUpperCase()} :- ${options.uri}",
          );
          Logger.instance.printLog("Header => ${options.headers}");
          Logger.instance.printLog("Request => ${options.data}");
          return handler.next(options);
        },
        onResponse: (response, handler) {
          Logger.instance.printLog(
            "${response.requestOptions.path} ${jsonEncode(response.data)}",
          );
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          Logger.instance.printLog(
            "${e.requestOptions.path} ${jsonEncode(e.response?.data)}",
          );
          return handler.next(e);
        },
      ),
    );
    _dio.options.followRedirects = false;
  }

  Map<String, String> getHeader({bool isAuth = false}) {
    if (isAuth) {
      final session = SupabaseHelper.instance.client.auth.currentSession;
      if (session != null) {
        String token = 'Bearer ${session.accessToken}';
        return {
          'user-agent': 'dio',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': token,
        };
      } else {
        String token = 'Bearer ${AppConfig.instance.anonKey}';
        return {
          'user-agent': 'dio',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': token,
        };
      }
    }
    return {
      'user-agent': 'dio',
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
  }

  Future<Response> get(String path, {Map<String, dynamic>? requestData}) async {
    try {
      _dio.options.headers = getHeader(isAuth: true);
      final response = await _dio.get(path, queryParameters: requestData);
      return response;
    } on DioException catch (e) {
      Logger.instance.printError("$path $e");
      return e.response!;
    }
  }

  Future<Response> getWithAuth(
    String path, {
    Map<String, dynamic>? requestData,
  }) async {
    try {
      _dio.options.headers = getHeader();
      final response = await _dio.get(path, queryParameters: requestData);
      return response;
    } on DioException catch (e) {
      Logger.instance.printError("$path $e");
      return e.response!;
    }
  }

  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? header,
  }) async {
    try {
      _dio.options.headers = header ?? getHeader(isAuth: true);
      final response = await _dio.post(path, data: data);
      return response;
    } on FunctionException catch (e) {
      Logger.instance.printError("${runtimeType.toString()} ${e.details}");
      final errorMessage = e.details['message'] ?? AppStrings.serverNotRespond;
      return Response(
        requestOptions: RequestOptions(path: path),
        data: {'message': errorMessage},
        statusCode: 500,
        statusMessage: errorMessage,
      );
    } on DioException catch (e) {
      Logger.instance.printError("$path ${e.response?.data}");
      final errorMessage =
          e.response?.data['message'] ?? AppStrings.serverNotRespond;
      return Response(
        requestOptions: RequestOptions(path: path),
        data: {'message': errorMessage},
        statusCode: 500,
        statusMessage: errorMessage,
      );
    }
  }

  Future<Response> put(String path, {dynamic data}) async {
    try {
      _dio.options.headers = getHeader(isAuth: true);
      final response = await _dio.put(path, data: data);
      return response;
    } on DioException catch (e) {
      Logger.instance.printError("$path $e");
      return e.response!;
    }
  }

  Future<Response> delete(String path, {dynamic data}) async {
    try {
      _dio.options.headers = getHeader(isAuth: true);
      final response = await _dio.delete(path, data: data);
      Logger.instance.printLog("$path ${jsonEncode(response.data)}");
      return response;
    } on DioException catch (e) {
      Logger.instance.printError("$path $e");
      return e.response!;
    }
  }
}
