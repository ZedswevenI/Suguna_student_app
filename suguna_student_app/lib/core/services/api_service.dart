import 'package:dio/dio.dart';

/// Base API Service class for handling HTTP requests using Dio
class ApiService {
  // Base URL - Update this with your actual API base URL
  static const String baseUrl = "https://portalapi.z7i.in/api/crm";
  // static const String baseUrl = 'http://143.110.182.180:3012/api/crm';
  // static const String baseUrl = 'http://143.110.191.245:3012/api/crm';
  // static const String baseUrl = 'http://139.59.74.100:3012/api/crm';
  // static const String baseUrl = 'http://192.168.0.102:3012/api/crm';

  // Timeout duration
  static const Duration timeout = Duration(seconds: 30);


  late Dio _dio;


  ApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: timeout,
        receiveTimeout: timeout,
        sendTimeout: timeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors for logging (optional, useful for debugging)
    _dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true, error: true),
    );

    // Add authentication interceptor (uncomment when needed)
    // _dio.interceptors.add(
    //   InterceptorsWrapper(
    //     onRequest: (options, handler) {
    //       // Add token to headers
    //       final token = Get.find<AuthService>().getToken();
    //       if (token != null) {
    //         options.headers['Authorization'] = 'Bearer $token';
    //       }
    //       return handler.next(options);
    //     },
    //   ),
    // );
  }

  /// Get headers for API requests
  Map<String, dynamic> getHeaders({Map<String, dynamic>? additionalHeaders}) {
    final headers = <String, dynamic>{};

    // Add authorization token if available
    // final token = Get.find<AuthService>().getToken();
    // if (token != null) {
    //   headers['Authorization'] = 'Bearer $token';
    // }

    if (additionalHeaders != null) {
      headers.addAll(additionalHeaders);
    }

    return headers;
  }

  /// Handle HTTP GET request
  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
        options: Options(
          headers: headers ?? getHeaders(),
          extra: options?.extra,
        ),
      );
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw ApiException(message: e.toString(), statusCode: 0);
    }
  }

  /// Handle HTTP POST request
  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    Options? options,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: body,
        options: Options(
          headers: headers ?? getHeaders(),
          extra: options?.extra,
        ),
      );
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw ApiException(message: e.toString(), statusCode: 0);
    }
  }

  /// Handle HTTP PUT request
  Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    Options? options,
  }) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: body,
        options: Options(
          headers: headers ?? getHeaders(),
          extra: options?.extra,
        ),
      );
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw ApiException(message: e.toString(), statusCode: 0);
    }
  }

  /// Handle HTTP DELETE request
  Future<Map<String, dynamic>> delete(
    String endpoint, {
    Map<String, dynamic>? headers,
    Options? options,
  }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        options: Options(
          headers: headers ?? getHeaders(),
          extra: options?.extra,
        ),
      );
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw ApiException(message: e.toString(), statusCode: 0);
    }
  }

  /// Handle HTTP PATCH request
  Future<Map<String, dynamic>> patch(
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
    Options? options,
  }) async {
    try {
      final response = await _dio.patch(
        endpoint,
        data: body,
        options: Options(
          headers: headers ?? getHeaders(),
          extra: options?.extra,
        ),
      );
      return _handleResponse(response);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw ApiException(message: e.toString(), statusCode: 0);
    }
  }

  /// Handle Dio response
  Map<String, dynamic> _handleResponse(Response response) {
    if (response.statusCode != null &&
        response.statusCode! >= 200 &&
        response.statusCode! < 300) {
      if (response.data == null) {
        return {'success': true};
      }

      if (response.data is Map<String, dynamic>) {
        return response.data as Map<String, dynamic>;
      } else if (response.data is List) {
        return {'success': true, 'data': response.data};
      } else {
        return {'success': true, 'data': response.data};
      }
    } else {
      throw ApiException(
        message: 'Unexpected status code: ${response.statusCode}',
        statusCode: response.statusCode ?? 0,
      );
    }
  }

  /// Handle Dio errors
  ApiException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(
          message: 'Connection timeout. Please check your internet connection.',
          statusCode: 0,
        );
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 0;
        final message = _getErrorMessage(error.response);
        return ApiException(message: message, statusCode: statusCode);
      case DioExceptionType.cancel:
        return ApiException(message: 'Request cancelled', statusCode: 0);
      case DioExceptionType.connectionError:
        return ApiException(
          message: 'No internet connection. Please check your network.',
          statusCode: 0,
        );
      default:
        return ApiException(
          message: error.message ?? 'An unexpected error occurred',
          statusCode: error.response?.statusCode ?? 0,
        );
    }
  }

  /// Get error message from response
  String _getErrorMessage(Response? response) {
    if (response == null) {
      return 'An error occurred';
    }

    try {
      final errorData = response.data;
      if (errorData is Map<String, dynamic>) {
        return errorData['message'] ??
            errorData['error'] ??
            errorData['msg'] ??
            'An error occurred';
      }
      return 'An error occurred (Status: ${response.statusCode})';
    } catch (e) {
      return 'An error occurred (Status: ${response.statusCode})';
    }
  }
}

/// Custom API Exception class
class ApiException implements Exception {
  final String message;
  final int statusCode;

  ApiException({required this.message, required this.statusCode});

  @override
  String toString() => message;
}
