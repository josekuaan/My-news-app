import 'package:dio/dio.dart';

/// Maps [DioException] types to human-readable error descriptions.
class NetworkError {
  String errorDescription = '';

  NetworkError({required this.errorDescription});

  NetworkError.fromDio(Object dioError) {
    _handleError(dioError);
  }

  void _handleError(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.cancel:
          errorDescription = 'Request was canceled';
          break;
        case DioExceptionType.sendTimeout:
          errorDescription = 'Send timeout';
          break;
        case DioExceptionType.connectionError:
          errorDescription =
              'Please check your network connection and try again';
          break;
        case DioExceptionType.connectionTimeout:
          errorDescription = 'Connection timeout, please try again';
          break;
        case DioExceptionType.receiveTimeout:
          errorDescription = 'Receive timeout';
          break;
        case DioExceptionType.unknown:
          errorDescription = 'Connection failed, please try again';
          break;
        case DioExceptionType.badResponse:
          _handleBadResponse(error);
          break;
        default:
          errorDescription = 'Something went wrong';
      }
    }
  }

  void _handleBadResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;

    switch (statusCode) {
      case 400:
      case 401:
      case 403:
      case 422:
      case 500:
        errorDescription = data is Map<String, dynamic>
            ? (data['message'] as String? ?? 'Something went wrong')
            : 'Something went wrong';
        break;
      case 502:
        errorDescription =
            error.response?.statusMessage ?? 'Bad gateway';
        break;
      default:
        errorDescription = 'Something went wrong';
    }
  }

  @override
  String toString() => errorDescription;
}
