import 'package:dio/dio.dart';

/// Centralized Dio HTTP client singleton.
///
/// Provides a pre-configured [Dio] instance with the Finnhub API
/// base URL and authentication token applied globally.
class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;

  ApiClient._internal();

  static const String _apiKey = 'crals9pr01qhk4bqotb0crals9pr01qhk4bqotbg';
  static const String _baseUrl = 'https://finnhub.io/api/v1';

  final Dio dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      queryParameters: {'token': _apiKey},
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );
}
