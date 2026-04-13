//json to dart  ممكن اعمل ب
// بس لازم اعمله مرة لوحدى
// once I see this shape {} or this [] I make a class
// constructor عندى 3 من ال
//واحد عادى
//constructor.fromJson  و واحد بيستقبل البيانات اسمه
// json file بتستقبل
// that contain parameters & values
//any parameter is a string
//but value is dynamic
//constructor.toJson بيبعت بيانات

import 'package:news_app/core/features/home/domain/entities/news_entity.dart';

///In clean arch we will use news Dto
class NewsDto {
  NewsDto({this.articles, this.status, this.totalResults});

  String? status;
  int? totalResults;
  List<ArticlesDto>? articles;

  NewsDto.fromJson(Map<String, dynamic> jsonFile) {
    status = jsonFile['status'];
    totalResults = jsonFile['totalResults'];
    if (jsonFile['articles'] != null) {
      articles = [];
      jsonFile['articles'].forEach((v) {
        articles!.add(ArticlesDto.fromJson(v)); /*خد بالك */
      });
    }
  }

  // to entity
  //make function to convert data from nes Dto to news entity
  NewsEntity toEntity() => NewsEntity(
    status: status ?? '',
    totalResults: totalResults ?? 0,
    articles:
        articles?.map((dto) => dto.toEntity()).toList() ?? [] /*CONVERT LIST*/,
  );
}

class ArticlesDto {
  ArticlesDto({
    this.author,
    this.content,
    this.description,
    this.publishedAt,
    this.source,
    this.title,
    this.url,
    this.urlToImage,
  });
  String? content;
  String? publishedAt;
  String? urlToImage;
  String? url;
  String? description;
  String? title;
  String? author;
  Source? source;
  ArticlesDto.fromJson(Map<String, dynamic> json) {
    content = json['content'];
    author = json['author'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    urlToImage = json['urlToImage'];
    publishedAt = json['publishedAt'];

    source = json['source'] != null ? Source.fromJson(json['source']) : null;
  }

  ArticlesEntity toEntity() => ArticlesEntity(
    content: content ?? '',
    publishedAt: publishedAt ?? '',
    urlToImage: urlToImage ?? '',
    url: url ?? '',
    description: description ?? '',
    title: title ?? '',
    author: author ?? '',
  );
}

class Source {
  Source({this.id, this.name});
  String? id;
  String? name;
  Source.fromJson(Map<String, dynamic> jsonObject) {
    if (jsonObject['id'] != null) {
      id = jsonObject['id'];
    }
    if (jsonObject['name'] != null) {
      name = jsonObject['name'];
    }
  }
}

//if انت مش محتاج ال 
// عشان اصلا عامله nullable
// ماعدا لما تحول من class to class