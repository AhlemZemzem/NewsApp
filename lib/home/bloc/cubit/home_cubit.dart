import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:news_app/config/enum/categories_type_news.dart';
import 'package:news_app/config/root/app_root.dart';
import 'package:news_app/home/components/music_and_sport/view/MusicAndSport.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final BuildContext context;
  HomeCubit(
    {required this.context}
  ) 
  : super(
     HomeState(
      pageController: PageController(),
      pagesInHome: const [
       MusicAndSportNews(
        categoriesTypeNews:CategoriesTypeNews.music,
       ),
       MusicAndSportNews(
        categoriesTypeNews:CategoriesTypeNews.sport,
       ),
      ],
    ),);
  void onTapTitlebottomBar(int index){
    emit(state.copyWith(
      selectedPage: index,
    ));
    state.pageController.animateToPage(
      index,
      duration: Duration(
        milliseconds: 300,
      ),
      curve: Curves.easeIn);
  }
  void onTapSearch(){
    Navigator.pushNamed(context, AppRoot.searchPage);
  }
}
