import 'dart:convert';
import 'package:http/http.dart' as http;

Future<String?> createRoom(String token) async {
  final response = await http.post(
    Uri.parse("https://api.videosdk.live/v2/rooms"),
    headers: {
      "Authorization": token,
    },
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    print("Room Created: ${data['roomId']}");
    return data['roomId'];
  } else {
    print("Failed to create room: ${response.body}");
    return null;
  }
}
