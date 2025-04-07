import 'package:dartz/dartz.dart';
import 'package:newsapp/features/news/data/models/news.dart';
import 'package:dio/dio.dart';
import 'package:newsapp/networks/network_error.dart';

class NewsRepository {
  final dio = Dio();
  final String apiKey =
      'crals9pr01qhk4bqotb0crals9pr01qhk4bqotbg'; // Replace with your API key
  final String baseUrl = 'https://finnhub.io/api/v1';

  Future<Either<String, NewsResponse>> getnews() async {
    try {
      var response =
          await dio.get('$baseUrl/news?category=general&token=$apiKey');

      if (response.statusCode == 200) {
        NewsResponse newsResponse = NewsResponse.fromJson({'news':response.data});
        return Right(newsResponse);
      } else {
        return Left(response.data['message']);
      }
    } catch (e) {
      print('NetworkError.fromDio(e)');
      print(NetworkError.fromDio(e));
      print('NetworkError.fromDio(e)');
      var errorMessage=NetworkError.fromDio(e);
      return Left(errorMessage.toString());
    }
  }
}
