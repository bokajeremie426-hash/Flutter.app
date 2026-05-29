// lib/services/chat_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ChatService {
  static const String apiKey = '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';
  static const String baseUrl = 'https://integrate.api.nvidia.com/v1/chat/completions';
  static const String model = 'meta/llama-3.1-8b-instruct';

  final List<Map<String, String>> _history = [];

  Future<String> sendMessage(String userMessage) async {
    // Ajouter le message utilisateur à l'historique
    _history.add({'role': 'user', 'content': userMessage});

    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode({
          'model': model,
          'messages': _history,
          'temperature': 0.7,
          'max_tokens': 1024,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final assistantMessage = data['choices'][0]['message']['content'] as String;
        _history.add({'role': 'assistant', 'content': assistantMessage});
        return assistantMessage;
      } else {
        return 'Erreur API : ${response.statusCode} - ${response.body}';
      }
    } catch (e) {
      return 'Erreur réseau : $e';
    }
  }

  void clearHistory() {
    _history.clear();
  }
}