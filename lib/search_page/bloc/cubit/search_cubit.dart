import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:news_app/config/enum/loading_type.dart';
import 'package:news_app/config/root/app_root.dart';
import 'package:news_app/data/api/model/news_model.dart';
import 'package:news_app/data/api/model/result_api.dart';
import 'package:news_app/data/api/news_api.dart';
import 'package:news_app/data/api/repository/news_api.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final BuildContext context;
  SearchCubit({required this.context}) : super(SearchState(
    textFieldController: TextEditingController()
  ));
  void onTapOKOnErrordialog(){
    emit(state.copyWith(
      loadingTypes: LoadingTypes.init,
      errorMassage:'',
    ));
  }
  Future<void>searchText() async {
    emit(state.copyWith(
      loadingTypes: LoadingTypes.loading,
    ));
    String textSearch = state.textFieldController.text.trim();
    NewsApiRepository newsApiRepository = NewsApiRepository(
      newsApi: NewsApi(),
  
    );
    ResultApi resultApi =
   await newsApiRepository.getSearchResult(searchText: textSearch);

   if (resultApi.isDone){
    List<NewsModel>news = List.from(resultApi.ResultOrError);
    emit(state.copyWith(
      loadingTypes: LoadingTypes.succussful,
      newsList: news,
    ));
   }else{
    emit(state.copyWith(
      errorMassage:resultApi.ResultOrError,
      loadingTypes: LoadingTypes.error,
    ));
   }
  }
   void onTapNews(NewsModel newsModel){
    Navigator.pushNamed(context, 
    AppRoot.showNewsContent,
    arguments: newsModel,);
  }
}
