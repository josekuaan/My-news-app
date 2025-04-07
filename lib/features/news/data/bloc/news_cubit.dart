import 'package:dartz/dartz.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/features/news/data/models/news.dart';
import 'package:newsapp/features/news/data/repository/news_repository.dart';

part 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(NewsInitial());
  final newsRepository = NewsRepository();

  getNews() async {
    try {
      emit(NewsLoading());
      Either<String, NewsResponse> post = await newsRepository.getnews();
      post.fold((l) => emit(NewsError(l)), (r) async {
        emit(NewsLoaded(newsResponse: r));
      });
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }
}
