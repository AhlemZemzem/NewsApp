import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/config/enum/categories_type_news.dart';
import 'package:news_app/config/enum/loading_type.dart';
import 'package:news_app/data/api/news_api.dart';
import 'package:news_app/data/api/repository/news_api.dart';
import 'package:news_app/home/components/music_and_sport/bloc/Music_and_sport_cubit.dart';
import 'package:news_app/home/components/widget/list_news.dart';
import 'package:news_app/home/components/widget/show_error.dart';

class MusicAndSportNews extends StatelessWidget {
  const MusicAndSportNews({super.key,
  required this.categoriesTypeNews,});
  final CategoriesTypeNews categoriesTypeNews;
  @override
  Widget build(BuildContext context) {
    return BlocProvider<MusicAndSportCubit>(
      
      create: (contextB) => MusicAndSportCubit(
        newsApiRepository: NewsApiRepository(
          newsApi: NewsApi(),
        ),
        categoriesTypeNews: categoriesTypeNews,
        context: context,
      ),
      child: BlocBuilder<MusicAndSportCubit, MusicAndSportState>(
        builder: (context, state) {
          if (state.loadingTypes == LoadingTypes.loading){
            return Center(child: CircularProgressIndicator(
              color: const Color.fromARGB(255, 109, 130, 166),
            ));
          }else if (state.loadingTypes == LoadingTypes.error){
          return ShowErrorMassage(errorMassage: state.errorMassage,);
          }else{
            return ListViewNews(newsList: state.listNews,);
          }
        },
      ),
    );
  }
}
