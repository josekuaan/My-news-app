import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:newsapp/core/network/api_client.dart';
import 'package:newsapp/core/network/network_error.dart';
import 'package:newsapp/features/news/data/models/news.dart';

/// Handles news-related API calls via the centralized [ApiClient].
class NewsRepository {
  final Dio _dio = ApiClient().dio;

  Future<Either<String, NewsResponse>> getNews() async {
    try {
      final response = await _dio.get('/news', queryParameters: {
        'category': 'general',
      });

      if (response.statusCode == 200) {
        final newsResponse =
            NewsResponse.fromJson({'news': response.data});
        return Right(newsResponse);
      } else {
        return Left(response.data['message'] as String? ??
            'Failed to load news');
      }
    } on DioException catch (e) {
      final errorMessage = NetworkError.fromDio(e);
      return Left(errorMessage.toString());
    }
  }
}
