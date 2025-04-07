import 'package:dio/dio.dart';

class NetworkError {
  String errorDescription = "";

  // ApiErrorModel? apiErrorModel;

  NetworkError({required this.errorDescription});

  NetworkError.fromDio(Object dioError) {
    _handleError(dioError);
  }

  void _handleError(Object error) {
    if (error is DioException) {
      var dioError = error;
      switch (dioError.type) {
        case DioExceptionType.cancel:
          errorDescription = "Request was Canceled";

          break;

        case DioExceptionType.sendTimeout:
          errorDescription = "Send Timeout";
          break;
        case DioExceptionType.connectionError:
          errorDescription = "Please check your network connection and try again";
          break;
        case DioExceptionType.connectionTimeout:
          errorDescription = "Connect Timeout please try again";
          break;
        case DioExceptionType.receiveTimeout:
          errorDescription = "Received Timeout";
          break;
        case DioExceptionType.unknown:
          print(DioExceptionType);
          errorDescription = "Connection failed, please try again";
          break;
        case DioExceptionType.badResponse:
          print(dioError.response!.statusCode);

          if (dioError.response!.statusCode == 400) {
              errorDescription = error.response!.data["message"];
          } else if (dioError.response!.statusCode == 401) {
            errorDescription = error.response!.data["message"]!;
          } else if (dioError.response!.statusCode == 403) {
              errorDescription = error.response!.data["message"];
          } else if (dioError.response!.statusCode! == 422) {
            errorDescription = error.response!.data["message"];
            return;
          } else if (dioError.response!.statusCode == 502) {
            errorDescription = dioError.response!.statusMessage!;
            return;
          } else if (dioError.response!.statusCode == 500) {
            errorDescription = error.response!.data["message"]!;
          } else {
            errorDescription = "Something went wrong";
          }
          break;
        default:
      }
    }
  }

  @override
  String toString() => errorDescription;
}
