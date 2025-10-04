import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:oladoc/ApiIntegration/Modelclass.dart';

class VideoApiServices {
  final String apiKey =
      "YDM3InHrPNeaVbcdAOo9fWUF0IC7Xkfdw54SsJUDXVRTL7zl1DuOB8pI";

  Future<List<VideoModel>> fetchVideo(String query) async {
    final response = await http.get(
      Uri.parse("https://api.pexels.com/videos/search?query=$query&per_page=5"),
      headers: {
        "Authorization": apiKey,
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('$data');
      final List videos = data['videos'];
      return videos.map((json) => VideoModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load videos");
    }
  }
}
