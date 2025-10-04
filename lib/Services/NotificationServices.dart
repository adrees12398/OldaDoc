

import 'dart:convert' show jsonEncode;

import 'package:http/http.dart' as http;

// Future<void> sendNotification(String targetUid) async {
//   final url = Uri.parse("http://192.168.18.73:3000/sendNotification");
//
//   final response = await http.post(
//     url,
//     headers: {"Content-Type": "application/json"},
//     body: jsonEncode({
//       "targetUid": targetUid,
//       "title": "Hello",
//       "body": "User A ne button press kiya",
//     }),
//   );
//   print("🔵 Response status: ${response.statusCode}"); // Add this
//   print("🔵 Response body: ${response.body}");
//
//   if (response.statusCode == 200) {
//     print("Notification sent successfully");
//   } else {
//     print("Failed: ${response.body}");
//   }
// }
Future<void> sendNotification(String targetUid) async{
  final url = Uri.parse("http://192.168.18.73:3000/sendNotification");
  final response = await http.post(
    url,
    headers: {"Content-Type" : "application/json"},
      body: jsonEncode({
        "targetUid" :targetUid,
        "title": "Hello Doctor",
        "body" : "Client wants a video Consultant",
      }),
  );
  print("Response status: ${response.statusCode}");
  print("Response body: ${response.body}");

  if(response.statusCode == 200){
    print("Notification sent Successfully");
  }else{
    print("Failed: ${response.body}");
  }
}