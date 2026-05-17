import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  static const String apiKey = "";

  static Future<String> askAI(String prompt) async {
    try {
      final response = await http.post(
        Uri.parse("https://api.openai.com/v1/chat/completions"),
        headers: {
          "Authorization": "Bearer $apiKey",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "model": "gpt-3.5-turbo",
          "messages": [
            {"role": "system", "content": "You are a business assistant."},
            {"role": "user", "content": prompt}
          ],
          "temperature": 0.7
        }),
      );

      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["choices"][0]["message"]["content"];
      } else {
        return "Error: ${response.body}";
      }
    } catch (e) {
      return "Connection error: $e";
    }
  }
}
