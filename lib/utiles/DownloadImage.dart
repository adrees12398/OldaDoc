import 'dart:ffi';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

Future<String?> downloadAndSaveImage(String? url) async {
  if (url == null) return null;
  try {
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      // Local directory ka path lo
      final dir = Directory('/storage/emulated/0/Pictures/MyApp');
      // File me save karo
      if (!dir.existsSync()) {
        dir.createSync(recursive: true);
      }
      String filename = "image_${DateTime.now().millisecondsSinceEpoch}.jpg";
      String filePath = "${dir.path}/$filename";

      final file = File(filePath);


      await file.writeAsBytes(response.bodyBytes);
      print("✅ Image saved at: $file");

      return filePath; // Local path return hoga
    }
  } catch (e) {
    print("⚠️ Image download failed: $e");
  }
  return null;
}
