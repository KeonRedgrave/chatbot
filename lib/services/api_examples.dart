import 'dart:convert';
import 'package:http/http.dart' as http;

/// Example: OpenAI API Integration
/// 
/// This is a reference implementation showing how to integrate with OpenAI's API.
/// You can use this to replace the simple pattern matching in ChatService.
class OpenAIService {
  static const String _apiKey = 'YOUR_OPENAI_API_KEY';
  static const String _apiUrl = 'https://api.openai.com/v1/chat/completions';

  static Future<String> generateResponse(String userMessage) async {
    try {
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo',
          'messages': [
            {
              'role': 'user',
              'content': userMessage,
            }
          ],
          'temperature': 0.7,
        }),
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw Exception('Request timeout'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'] as String;
      } else {
        throw Exception('Failed to get response: ${response.statusCode}');
      }
    } catch (e) {
      return 'Sorry, I encountered an error: $e';
    }
  }
}

/// Example: Google Dialogflow Integration
class DialogflowService {
  static const String _projectId = 'YOUR_PROJECT_ID';
  static const String _accessToken = 'YOUR_ACCESS_TOKEN';

  static Future<String> generateResponse(String userMessage) async {
    try {
      final response = await http.post(
        Uri.parse(
          'https://dialogflow.googleapis.com/v2/projects/$_projectId/agent/sessions/unique-session:detectIntent',
        ),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_accessToken',
        },
        body: jsonEncode({
          'queryInput': {
            'text': {
              'text': userMessage,
              'languageCode': 'en-US',
            }
          }
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['result']['fulfillment']['speech'] as String;
      } else {
        throw Exception('Failed to get response: ${response.statusCode}');
      }
    } catch (e) {
      return 'Sorry, I encountered an error: $e';
    }
  }
}

/// Example: Custom Backend Integration
class CustomBackendService {
  static const String _baseUrl = 'https://your-backend.com';

  static Future<String> generateResponse(String userMessage) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/api/chat'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'message': userMessage,
        }),
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw Exception('Request timeout'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['response'] as String;
      } else {
        throw Exception('Failed to get response: ${response.statusCode}');
      }
    } catch (e) {
      return 'Sorry, I encountered an error: $e';
    }
  }
}
