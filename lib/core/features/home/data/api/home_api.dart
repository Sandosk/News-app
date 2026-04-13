import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:news_app/core/features/home/data/models/news_model.dart';
import 'package:news_app/core/features/home/data/api/model/result_api.dart';

//Uri.https parameters:
//1- authority = Base url
//2- unencodedPath = endpoit
@lazySingleton
@injectable
class HomeApi {
  //https://  newsapi.org  /v2/everything ?q=bitcoin  &  apiKey=d05b2ad7a98c4b3cac4915bdb3b2806e
  Future<ResultApi<NewsDto>> everything() async {
    try {
      Uri url = Uri.https('newsapi.org', '/v2/everything', {
        'q': 'bitcoin',
        'apiKey': 'd05b2ad7a98c4b3cac4915bdb3b2806e',
      });
      var response = await http.get(url); //status code , body, ...  بجيب الناتج
      // Future من نوع get
      var responseString = response.body; // String بجيب الرد على هيئة
      var json = jsonDecode(responseString); // json بحول الرد على هيئة
      var newsApi = NewsDto.fromJson(json);
      return SuccsessAPI<NewsDto>(newsApi);
    } catch (e) {
      return ErrorAPI<NewsDto>(e.toString());
    }

    // log(json['articles'][0]['source']['name']); model انا مش فاضى اقعد اكتب ده كل شوية لذا هعمل
  }
}
