import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:news_app/config/enum/categories_type_news.dart';
import 'package:news_app/config/enum/loading_type.dart';
import 'package:news_app/config/root/app_root.dart';
import 'package:news_app/data/api/model/news_model.dart';
import 'package:news_app/data/api/model/result_api.dart';
import 'package:news_app/data/api/repository/news_api.dart';

part 'Music_and_sport_state.dart';

class MusicAndSportCubit extends Cubit<MusicAndSportState> {
  final NewsApiRepository newsApiRepository;
  final CategoriesTypeNews categoriesTypeNews;
  final BuildContext context;
  MusicAndSportCubit({required this.newsApiRepository,
  required this.context,
  required this.categoriesTypeNews,
  }) : super(const MusicAndSportState()){
    getNews();
  }
  Future<void> getNews() async{
   final ResultApi resultApi =await newsApiRepository.getNews(
     CategoriesTypeNews:categoriesTypeNews);
    if (resultApi.isDone){
    List<NewsModel> newsList = List.from(resultApi.ResultOrError);
    emit(state.copyWith(
      loadingTypes: LoadingTypes.succussful,
      listNews: newsList,
      errorMassage:'',
    ));
    } else{
      emit(state.copyWith(
        errorMassage:resultApi.ResultOrError,
        loadingTypes: LoadingTypes.error,
      ));
    }
  }
  void refreshdata(){
   emit(state.copyWith(loadingTypes:LoadingTypes.loading));
   getNews();
  }
  void onTapNews(NewsModel newsModel){
    Navigator.pushNamed(context, 
    AppRoot.showNewsContent,
    arguments: newsModel,);
  }
}
