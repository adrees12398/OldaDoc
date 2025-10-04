import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:oladoc/ApiIntegrationHealthScreen/ModelClass.dart';
import 'package:oladoc/OfflineDataBase/DatabaseHelper.dart';
import 'package:oladoc/utiles/DownloadImage.dart';

class ApiServices {
  static const apikey = "9a52925ff8c5475a9fb5f9fc7d60b782";
  static const baseUrl = "https://newsapi.org/v2";

  Future<List<Article>> fetchHeadlines({String country = "us"}) async {
    final dbHelper = DataBaseHelper();
    try {
      final url = Uri.parse(
        "$baseUrl/top-headlines?country=$country&apiKey=$apikey",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        print(response.body);
        final newsresponse = NewsResponse.fromJson(json);

        // Agar API se articles aaye to unko SQLite me save karo
        // if (newsresponse.articles != null && newsresponse.articles!.isNotEmpty) {
        //   for (var article in newsresponse.articles!) {
        //     String? localPath;
        //     if(article.urlToImage != null  && article.urlToImage!.isNotEmpty){
        //       localPath = await  downloadAndSaveImage(article.urlToImage!);
        //     }
        //     Article newArticle = Article(
        //       source:article.source,
        //       author: article.author,
        //       title: article.title,
        //       description: article.description,
        //       url: article.url,
        //       urlToImage: article.urlToImage,
        //       publishedAt: article.publishedAt,
        //       content: article.content,
        //       localImagePath: localPath,
        //     );
        //     await dbHelper.insertArticle(newArticle);
        //   }
        //   print("✅ Articles saved to SQLite");
        //   return newsresponse.articles!;
        // }
        if (newsresponse.articles != null &&
            newsresponse.articles!.isNotEmpty) {
          for (var articale in newsresponse.articles!) {
            String? localPath;
            if (articale.urlToImage != null &&
                articale.urlToImage!.isNotEmpty) {
              localPath = await downloadAndSaveImage(articale.urlToImage!);
              Article newArticle = Article(
                source: articale.source,
                author: articale.author,
                title: articale.title,
                description: articale.description,
                url: articale.url,
                publishedAt: articale.publishedAt,
                content: articale.content,
                localImagePath: articale.localImagePath,
              );
              await dbHelper.insertArticle(newArticle);
            }
            return newsresponse.articles!;
          }
        }
      }
      // Agar API se empty response aya to SQLite return karo
      return await dbHelper.getArticlesList();
    } catch (e) {
      print("⚠️ API failed: $e");
      // Agar internet off ya API error hai to SQLite ka data return karo
      return await dbHelper.getArticlesList();
    }
  }
}
