import 'dart:convert'; // <--- à importer
import 'package:flutter/material.dart';
import 'package:news_app/config/extension/string.dart';
import 'package:news_app/data/api/model/result_api.dart';
import 'package:http/http.dart' as http;
import '../../config/enum/categories_type_news.dart';

class NewsApi {
  Future<ResultApi> getNews({
    required CategoriesTypeNews CategoriesTypeNews,
  }) async {
    try {

      Uri uri = Uri.https(
        ''.baseUrlNews,
        ''.baseUrlWithTop,
        {
          'country': 'us',
          'category': CategoriesTypeNews.value,
          'apiKey': ''.getApiKey,
        }
      );

      debugPrint("👉 URL construite : $uri");

      var response = await http.get(uri);
      debugPrint("📡 Status code : ${response.statusCode}");
    print(response.statusCode);
if (response.statusCode == 200) {
  return ResultApi(isDone: true, ResultOrError: response.body); 
}
 else {
        debugPrint("❌ Erreur serveur : ${response.body}");
        return ResultApi(
          isDone: false,
          ResultOrError: 'Some error occurred in server',
        );
      }
    } catch (e) {
      debugPrint("🔥 Exception attrapée : $e");
      return ResultApi(isDone: false, ResultOrError: 'Some error occurred');
    }
  }

    Future<ResultApi> getsearchResult({
     required String searchText,
  }) async {
    try {

      Uri uri = Uri.https(
        ''.baseUrlNews,
        ''.baseUrlUrlWithEverything,
        {
          'q': searchText,
          'sortBy': 'publishedAt',
          'apiKey': ''.getApiKey,
        }
      );

      debugPrint("👉 URL construite : $uri");

      var response = await http.get(uri);
      debugPrint("📡 Status code : ${response.statusCode}");
    print(response.statusCode);
if (response.statusCode == 200) {
  return ResultApi(isDone: true, ResultOrError: response.body); 
}
 else {
        debugPrint("❌ Erreur serveur : ${response.body}");
        return ResultApi(
          isDone: false,
          ResultOrError: 'Some error occurred in server',
        );
      }
    } catch (e) {
      debugPrint("🔥 Exception attrapée : $e");
      return ResultApi(isDone: false, ResultOrError: 'Some error occurred');
    }
  }
}
