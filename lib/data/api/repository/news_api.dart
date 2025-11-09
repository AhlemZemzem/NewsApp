
 import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:news_app/data/api/model/news_model.dart';
import 'package:news_app/data/api/model/result_api.dart';
import 'package:news_app/data/api/news_api.dart';

import '../../../config/enum/categories_type_news.dart';

class NewsApiRepository{
    final NewsApi newsApi;
    NewsApiRepository({required this.newsApi});
    Future<ResultApi> getNews({
        required CategoriesTypeNews CategoriesTypeNews,

        }) async {
          final connectivityResult = await Connectivity().checkConnectivity();

         if (connectivityResult != ConnectivityResult.none) {
            ResultApi resultApi =
            await newsApi.getNews(CategoriesTypeNews: CategoriesTypeNews);
            if(resultApi.isDone){
              Map<String, dynamic> data =jsonDecode(resultApi.ResultOrError);
              List dataJsonList =List.from(data['articles']);
              List<NewsModel> listNews = [];
              for (var element in dataJsonList){
                listNews.add(NewsModel.fromJson(element));
              }
                return ResultApi(isDone: true, ResultOrError: listNews);
            }else {
                return resultApi;
            }
         } else {
        return ResultApi(
        isDone: false,
         ResultOrError: 'No internet access',
        );
        }


        }
    Future<ResultApi> getSearchResult({
        required String searchText,

        }) async {
          final connectivityResult = await Connectivity().checkConnectivity();

         if (connectivityResult != ConnectivityResult.none) {
            ResultApi resultApi =
            await newsApi.getsearchResult(searchText: searchText);
            if(resultApi.isDone){
              Map<String, dynamic> data =jsonDecode(resultApi.ResultOrError);
              List dataJsonList =List.from(data['articles']);
              List<NewsModel> listNews = [];
              for (var element in dataJsonList){
                listNews.add(NewsModel.fromJson(element));
              }
                return ResultApi(isDone: true, ResultOrError: listNews);
            }else {
                return resultApi;
            }
         } else {
        return ResultApi(
        isDone: false,
         ResultOrError: 'No internet access',
        );
      
        

         }}
 }