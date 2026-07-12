import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:newsapp/features/news/data/models/news.dart';
import 'package:newsapp/features/news/data/repository/news_repository.dart';

part 'news_state.dart';

/// Cubit responsible for fetching and managing the news feed state.
class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(NewsInitial());

  final NewsRepository _newsRepository = NewsRepository();

  Future<void> getNews() async {
    try {
      emit(NewsLoading());
      final Either<String, NewsResponse> result =
          await _newsRepository.getNews();
      result.fold(
        (error) => emit(NewsError(error)),
        (response) => emit(NewsLoaded(newsResponse: response)),
      );
    } on DioException catch (e) {
      emit(NewsError(e.message ?? 'Network request failed'));
    }
  }
}
