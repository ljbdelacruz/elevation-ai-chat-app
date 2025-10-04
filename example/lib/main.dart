import 'package:flutter/material.dart';
import 'package:chatty_client_app/chatty_client_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the package (loads .env file if available)
  await ChattyClientApp.initialize();

  // Option 1: Configure directly with static method
  // baseUrl will be fetched from .env if not provided
  await ChattyClientApp.configure(
    integrationKey: '1234',
    partnerCustomerId: '1ee',
    // baseUrl is optional - will use .env BASE_URL if not specified
  );

  // Debug: Print the configured baseUrl
  final baseUrl = await ChattyClientApp.getBaseUrl();
  print('🔧 Configured Base URL: $baseUrl');

  // Option 2: For web, try to initialize from URL parameters
  // This will also load baseUrl from .env if not in URL params
  // await ChattyClientApp.initializeFromUrl();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chatty Client Example',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ChatScreen(),
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const ChatWidget(
      title: 'Chatty Support',
      primaryColor: Colors.blue,
      userMessageColor: Colors.blue,
      // maxWidth: 800, // Remove or set to null for full-width responsive design
    );
  }
}
