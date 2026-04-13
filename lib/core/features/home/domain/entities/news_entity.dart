///like NewsModel but just takes the data without dealing with json
/// Don't make any nullable data just make a default data
/// I delete the source cause I don't use it
class NewsEntity {
  NewsEntity({
    this.articles = const [],
    this.status = '',
    this.totalResults = 0,
  });

  String status;
  int totalResults;
  List<ArticlesEntity> articles;
}

class ArticlesEntity {
  ArticlesEntity({
    this.author = '',
    this.content = '',
    this.description = '',
    this.publishedAt = '',
    this.title = '',
    this.url = '',
    this.urlToImage = '',
  });
  String content;
  String publishedAt;
  String urlToImage;
  String url;
  String description;
  String title;
  String author;
}
