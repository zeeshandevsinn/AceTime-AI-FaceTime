import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart' as http;
class chatprovider extends ChangeNotifier {
  int count = 0;
  List<String> response = [];
  List<String> input = [];
  bool loading = false;

  Future<bool> sendRequest(String description) async {
    // Add input
    input.add(description);

    response.add("");

    loading = true;
    notifyListeners();

    final url = Uri.parse(
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash-latest:generateContent?key=AIzaSyDuEh3XJjvQuWJgckY6j5MtH472d_-cu3E");
    final headers = {"content-type": "application/json"};
    final data = jsonEncode({
      "contents": [
        {
          "parts": [
            {"text": description}
          ]
        }
      ]
    });

    final responce = await http.post(url, headers: headers, body: data);
    loading = false;

    if (responce.statusCode == 200) {
      final decoded = jsonDecode(responce.body);
      final ans = decoded['candidates'][0]['content']['parts'][0]['text'];

      // Replace the last empty response with the real answer
      response[response.length - 1] = ans;

      count++;
      notifyListeners();
      return true;
    } else {
      // Replace reserved slot with error message
      response[response.length - 1] = "⚠️ Something went wrong";
      notifyListeners();
      return false;
    }
  }
}
