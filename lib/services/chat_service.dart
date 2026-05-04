import 'package:flutter/material.dart';
import '../models/message.dart';

class ChatService extends ChangeNotifier {
  final List<Message> _messages = [];
  bool _isLoading = false;

  List<Message> get messages => _messages;
  bool get isLoading => _isLoading;

  ChatService() {
    // Add welcome message on init
    _messages.add(
      Message(
        id: '0',
        text: 'Hello! 👋 How can I help you today?',
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    // Add user message
    final userMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );

    _messages.add(userMessage);
    notifyListeners();

    // Simulate API call with delay
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    // Generate bot response
    final botResponse = _generateResponse(text);
    final botMessage = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: botResponse,
      isUser: false,
      timestamp: DateTime.now(),
    );

    _messages.add(botMessage);
    _isLoading = false;
    notifyListeners();
  }

  String _generateResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();

    // Simple response logic
    if (lowerMessage.contains('hello') || 
        lowerMessage.contains('hi') ||
        lowerMessage.contains('hey')) {
      return 'Hello! Great to chat with you. What can I help you with?';
    } else if (lowerMessage.contains('how are you')) {
      return 'I\'m doing great, thanks for asking! How about you?';
    } else if (lowerMessage.contains('what is your name')) {
      return 'I\'m FLUTTER CHATBOT, your friendly AI assistant! 🤖';
    } else if (lowerMessage.contains('help') || lowerMessage.contains('assist')) {
      return 'I\'m here to help! You can ask me questions, and I\'ll do my best to assist you.';
    } else if (lowerMessage.contains('thank')) {
      return 'You\'re welcome! Happy to help. 😊';
    } else if (lowerMessage.contains('bye') || 
               lowerMessage.contains('goodbye') ||
               lowerMessage.contains('see you')) {
      return 'Goodbye! Feel free to message me anytime. 👋';
    }

    return 'That\'s interesting! Tell me more about that, or feel free to ask me anything else.';
  }

  void clearMessages() {
    _messages.clear();
    _messages.add(
      Message(
        id: '0',
        text: 'Hello! 👋 How can I help you today?',
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );
    notifyListeners();
  }
}
