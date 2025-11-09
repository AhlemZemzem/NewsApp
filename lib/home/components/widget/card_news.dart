import 'package:flutter/material.dart';
import 'package:news_app/data/api/model/news_model.dart';

class CardNews extends StatelessWidget {
  const CardNews({super.key,
  required this.onTapNews,
  required this.news,
  });
   final NewsModel news;
   final Function() onTapNews;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        height: 160,
        child: InkWell(
          onTap: onTapNews,
          child: Card(
            child: Row(
              children: [
                SizedBox(width: 10,),
          
                Expanded(child: news.urlToImage == null
                
                ? const Center(
                  child: Text('No Image',
                  style: TextStyle(
                    color: Colors.white,
                  
                  ),),
                ):Image.network(news.urlToImage!,
                loadingBuilder: (context, child, loadingProgress) {
                  return loadingProgress == null ? child :const Center(child: CircularProgressIndicator(color: Color.fromARGB(255, 83, 147, 178),),);
                },
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child:Text('Image error',
                    style: TextStyle(
                      color: Colors.white,
                      ),
                    ),
                  );
                },
                )),
               SizedBox(width: 10,),
                Expanded(flex:2,
                 child:Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(news.title,
                    style: TextStyle(fontSize: 15,
                    color: Colors.white),
                    maxLines: 2,),
                    Text(news.description?? '',
                    style: TextStyle(fontSize: 12,
                    color: Colors.white),
                    maxLines: 3,),
                    Row(
                      children: [
                        Text(
                          'Created At : '
                        ),
                        Text(news.publishedAt.split('T').first)
                      ],
                    )
                  ],
                 ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}