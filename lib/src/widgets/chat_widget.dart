import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../services/api_service.dart';
import 'order_summary_widget.dart';

/// A responsive chat widget that displays messages and handles user input
class ChatWidget extends StatefulWidget {
  final String? integrationKey;
  final String? partnerCustomerId;
  final String? baseUrl;
  final Color? primaryColor;
  final Color? userMessageColor;
  final Color? botMessageColor;
  final String? title;
  final double? maxWidth;

  const ChatWidget({
    Key? key,
    this.integrationKey,
    this.partnerCustomerId,
    this.baseUrl,
    this.primaryColor,
    this.userMessageColor,
    this.botMessageColor,
    this.title,
    this.maxWidth,
  }) : super(key: key);

  @override
  State<ChatWidget> createState() => _ChatWidgetState();
}

class _ChatWidgetState extends State<ChatWidget> {
  final List<ChatMessage> _messages = [];
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      Future.delayed(const Duration(milliseconds: 100), () {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    }
  }

  Future<void> _handleSubmit(String text) async {
    if (text.trim().isEmpty) return;

    _textController.clear();

    // Add user message
    setState(() {
      _messages.add(ChatMessage(text: text, isUser: true));
    });
    _scrollToBottom();

    // Show loading state
    setState(() {
      _isLoading = true;
    });

    try {
      // Send message to API - now returns ChatResponse directly
      final chatResponse = await ApiService.sendMessage(
        message: text,
        integrationKey: widget.integrationKey,
        partnerCustomerId: widget.partnerCustomerId,
        baseUrl: widget.baseUrl,
      );

      // Add bot message with product data
      setState(() {
        _messages.add(ChatMessage(
          text: chatResponse.message,
          isUser: false,
          chatResponse: chatResponse,
        ));
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e) {
      // Show error in snackbar instead of chat
      setState(() {
        _isLoading = false;
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send message: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
            action: SnackBarAction(
              label: 'Retry',
              textColor: Colors.white,
              onPressed: () => _handleSubmit(text),
            ),
          ),
        );
      }
    }
  }

  void _handleOrderSubmit(List<dynamic> products) async {
    // Show loading state
    setState(() {
      _isLoading = true;
    });

    try {
      // Use API service to submit order
      final chatResponse = await ApiService.submitOrder(
        products: products,
        integrationKey: widget.integrationKey,
        partnerCustomerId: widget.partnerCustomerId,
        baseUrl: widget.baseUrl,
      );

      // Add bot response
      setState(() {
        _messages.add(ChatMessage(
          text: chatResponse.message,
          isUser: false,
          chatResponse: chatResponse,
        ));
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to submit order: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }

  Widget _buildMessage(ChatMessage message) {
    final isUser = message.isUser;
    final userMsgColor = widget.userMessageColor ?? Colors.blue[700]!;
    final botMsgColor = widget.botMessageColor ?? Colors.grey[300]!;

    // If message has products, show order summary widget
    if (!isUser && message.hasProducts && message.chatResponse != null) {
      return Align(
        alignment: Alignment.centerLeft,
        child: OrderSummaryWidget(
          chatResponse: message.chatResponse!,
          onSubmitOrder: _handleOrderSubmit,
        ),
      );
    }

    // Regular message bubble
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
        decoration: BoxDecoration(
          color: isUser ? userMsgColor : botMsgColor,
          borderRadius: BorderRadius.circular(18),
        ),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.7,
        ),
        child: Text(
          message.text,
          style: TextStyle(
            color: isUser ? Colors.white : Colors.black87,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildMessageList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(8),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        return _buildMessage(_messages[index]);
      },
    );
  }

  Widget _buildInputArea() {
    final primaryColor = widget.primaryColor ?? Colors.blue;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: 'Type a message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
              ),
              onSubmitted: _isLoading ? null : _handleSubmit,
              enabled: !_isLoading,
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: primaryColor,
            child: IconButton(
              icon: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.send, color: Colors.white),
              onPressed: _isLoading
                  ? null
                  : () => _handleSubmit(_textController.text),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.title ?? 'Chat';
    final screenWidth = MediaQuery.of(context).size.width;
    
    // Use maxWidth only if screen is wider than maxWidth
    final shouldConstrain = widget.maxWidth != null && screenWidth > widget.maxWidth!;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: widget.primaryColor ?? Colors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: Center(
        child: Container(
          constraints: shouldConstrain 
              ? BoxConstraints(maxWidth: widget.maxWidth!)
              : const BoxConstraints(),
          child: Column(
            children: [
              Expanded(
                child: _messages.isEmpty
                    ? Center(
                        child: Text(
                          'Start a conversation',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 16,
                          ),
                        ),
                      )
                    : _buildMessageList(),
              ),
              _buildInputArea(),
            ],
          ),
        ),
      ),
    );
  }
}
