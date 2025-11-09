import 'package:flutter/material.dart';
import 'package:news_app/data/api/model/news_model.dart';
import 'package:news_app/home/widget/rowtext.dart';

class ShowSingleNews extends StatelessWidget {
  const ShowSingleNews({super.key,
  required this.newsModel});
  final NewsModel newsModel;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('News Review'),),
      body:SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Column(
            children: [
              Expanded(
            child: newsModel.urlToImage == null
          ? const Center(
              child: Text(
                'No Image',
                style: TextStyle(color: Colors.white),
              ),
            )
          : Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20), 
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 246, 242, 242).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              clipBehavior: Clip.hardEdge, // pour que l’image respecte le borderRadius
              child: Image.network(
                newsModel.urlToImage!,
                fit: BoxFit.cover, // couvre tout l'espace
                loadingBuilder: (context, child, loadingProgress) {
                  return loadingProgress == null
                      ? child
                      : const Center(
                          child: CircularProgressIndicator(
                            color: Color.fromARGB(255, 83, 147, 178),
                          ),
                        );
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Text(
                      'Image error',
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 15,),
           SingleChildScrollView(
             child: Expanded(child: Column(
              children: [
             RowTitle(
            title:'Author : ',
            value: newsModel.author ?? '',
          ),
             RowTitle(
            title:'publishedAt : ',
            value: newsModel.publishedAt,
          ),
          RowTitle(
            title:'Title : ',
            value: newsModel.title,
          ),
          RowTitle(
            title:'Description : ',
            value: newsModel.description ?? '',
          ),
             
          RowTitle(
            title:'Content : ',
            value: newsModel.content ?? '',
          ),
              ],
             )),
           )
              
            ],
          ),
        ),
      ),
    );
  }
}