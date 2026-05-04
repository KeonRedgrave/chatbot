# Flutter Chatbot

A simple yet powerful Flutter chatbot application with a clean Material Design UI.

## Features

- 💬 Real-time message sending and receiving
- 🤖 AI-like chatbot responses with pattern matching
- ⏰ Message timestamps
- 🎨 Clean Material Design UI
- 📱 Responsive design for all screen sizes
- 💾 State management with Provider
- 🔄 Loading indicators for better UX
- 🗑️ Clear chat history

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── message.dart         # Message model
├── screens/
│   └── chat_screen.dart     # Main chat UI screen
├── services/
│   └── chat_service.dart    # Chat business logic & API service
└── widgets/
    └── chat_bubble.dart     # Reusable chat message widget
```

## Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (comes with Flutter)

### Installation

1. **Get dependencies:**
   ```bash
   flutter pub get
   ```

2. **Run the app:**
   ```bash
   flutter run
   ```

3. **Build release:**
   ```bash
   flutter build apk          # Android
   flutter build ios          # iOS
   flutter build web          # Web
   ```

## Dependencies

- **provider**: State management
- **http**: For API calls (ready for integration)
- **intl**: Date/time formatting
- **cupertino_icons**: iOS-style icons

## How to Customize

### Add Your Own API

Update the `ChatService` class in [lib/services/chat_service.dart](lib/services/chat_service.dart):

```dart
Future<void> sendMessage(String text) async {
  // ...existing code...
  
  // Replace the _generateResponse call with:
  final botResponse = await _callYourAPI(text);
  
  // ...rest of code...
}

Future<String> _callYourAPI(String userMessage) async {
  final response = await http.post(
    Uri.parse('YOUR_API_ENDPOINT'),
    body: {'message': userMessage},
  );
  return json.decode(response.body)['response'];
}
```

### Customize Bot Responses

Edit the `_generateResponse` method in [lib/services/chat_service.dart](lib/services/chat_service.dart) to add more response patterns or integrate with a real AI service like OpenAI, Hugging Face, or custom backends.

### Change Color Scheme

Update the theme in [lib/main.dart](lib/main.dart):

```dart
theme: ThemeData(
  primarySwatch: Colors.blue,  // Change this color
  useMaterial3: true,
),
```

## File Descriptions

- **main.dart**: Sets up the Flutter app with Provider state management
- **chat_screen.dart**: Main UI with message list, input field, and control buttons
- **chat_service.dart**: Handles chat logic, message management, and bot responses
- **message.dart**: Data model for chat messages
- **chat_bubble.dart**: Reusable widget for displaying individual messages

## Next Steps

- [ ] Connect to a real API (OpenAI, Dialogflow, etc.)
- [ ] Add message persistence (local database)
- [ ] Implement user authentication
- [ ] Add image/file sharing support
- [ ] Implement voice messages
- [ ] Add message search functionality
- [ ] Create user profiles with conversation history

## License

MIT License - feel free to use this project for learning and development!