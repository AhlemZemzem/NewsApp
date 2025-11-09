import 'package:flutter/material.dart';
import 'package:news_app/config/root/app_root.dart';
import 'package:news_app/data/api/model/news_model.dart';
import 'package:news_app/home/home.dart';
import 'package:news_app/search_page/search_page.dart';

import '../../show_single_news/show_single_news.dart';

class OnGenerateRoot {
 static  Route<dynamic>? onGenerateRoute(RouteSettings RouteSettings){
    switch(RouteSettings.name){
      case AppRoot.home:
      return MaterialPageRoute(builder: (context) => const Home());
      case AppRoot.searchPage:
      return MaterialPageRoute(builder: (context) => const SearchPage());
      case AppRoot.showNewsContent:
         NewsModel newsModel = RouteSettings.arguments as NewsModel;
      return MaterialPageRoute(
        builder: (context)=> ShowSingleNews(
            newsModel: newsModel,
      ));
    }
    return null;
  }
}