import 'chat_response.dart';

/// Model class for chat messages
class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final ChatResponse? chatResponse; // For messages with product data

  ChatMessage({
    required this.text,
    required this.isUser,
    DateTime? timestamp,
    this.chatResponse,
  }) : timestamp = timestamp ?? DateTime.now();

  bool get hasProducts => chatResponse?.hasProducts ?? false;
}
