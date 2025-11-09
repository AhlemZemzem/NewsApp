class NewsModel {
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? urlToImage;
  final String publishedAt;
  final String? content;
  final sourceModel source;
  NewsModel({
     this.author,
     this.content,
     this.description,
    required this.publishedAt,
    required this.title,
    required this.url,
     this.urlToImage,
    required this.source,
  });
  factory NewsModel.fromJson(Map<String, dynamic> json){return NewsModel(
    author: json['author'], 
    publishedAt:json['publishedAt'] , 
    title: json['title'], 
    url: json['url'],
    content: json['content'],
    description: json['description'],
    urlToImage: json['urlToImage'],
    source: sourceModel.fromJson(json['source']),
  );
}}
class sourceModel{
 final String? id;
 final String name;
 sourceModel({
  required this.name,
  this.id,
 });
 factory sourceModel.fromJson(Map<String, dynamic> json) => sourceModel(
 name: json['name'],
 id:json['id']);
}