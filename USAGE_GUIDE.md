# Chatty Client App - Usage Guide

## Quick Start

### 1. Setup .env File

Copy the example file and configure your base URL:

```bash
cp .env.example .env
```

Edit `.env`:
```env
BASE_URL=http://localhost:3000
```

### 2. Basic Implementation

```dart
import 'package:flutter/material.dart';
import 'package:chatty_client_app/chatty_client_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize package (loads .env)
  await ChattyClientApp.initialize();
  
  // Configure credentials
  await ChattyClientApp.configure(
    integrationKey: '1234',
    partnerCustomerId: '1ee',
  );
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: ChatWidget(),
      ),
    );
  }
}
```

## Integration Methods

### Method 1: Static Configuration (Mobile/Desktop Apps)

Best for mobile and desktop apps where credentials are set programmatically:

```dart
await ChattyClientApp.initialize();
await ChattyClientApp.configure(
  integrationKey: 'your_key',
  partnerCustomerId: 'customer_id',
  baseUrl: 'https://api.example.com', // optional
);
```

### Method 2: URL Parameters (Web Apps)

Best for web apps where credentials come from URL:

```dart
// URL: https://yourapp.com/?integrationKey=1234&partnerCustomerId=1ee
await ChattyClientApp.initializeFromUrl();
```

### Method 3: Widget-Level Configuration

Best for dynamic scenarios or multiple chat instances:

```dart
ChatWidget(
  integrationKey: 'dynamic_key',
  partnerCustomerId: 'dynamic_customer',
  baseUrl: 'https://api.example.com',
)
```

## Configuration Priority

### For baseUrl:
1. Widget parameter
2. URL parameter (web only)
3. .env file `BASE_URL`
4. Default: `http://localhost:3000`

### For integrationKey and partnerCustomerId:
1. Widget parameter
2. URL parameter (web only)
3. Stored configuration (via `configure()`)

## Web Deployment

### Setup for Web

1. Add `.env` to your `pubspec.yaml`:
```yaml
flutter:
  assets:
    - .env
```

2. Create `.env` file:
```env
BASE_URL=https://your-api-domain.com
```

3. Initialize in your app:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Option A: URL parameters with .env fallback
  final initialized = await ChattyClientApp.initializeFromUrl();
  
  if (!initialized) {
    // Option B: Fallback configuration
    await ChattyClientApp.initialize();
    await ChattyClientApp.configure(
      integrationKey: 'fallback_key',
      partnerCustomerId: 'fallback_customer',
    );
  }
  
  runApp(MyApp());
}
```

### URL Parameter Examples

```
# Full configuration in URL
https://yourapp.com/?integrationKey=1234&partnerCustomerId=1ee&baseUrl=https://api.example.com

# Using .env for baseUrl
https://yourapp.com/?integrationKey=1234&partnerCustomerId=1ee

# Alternative parameter names
https://yourapp.com/?integration_key=1234&customer_id=1ee&api_url=https://api.example.com
```

## API Response Format

The package expects the API to return a response with one of these fields:
- `response` - The bot's message
- `message` - Alternative message field

Example API response:
```json
{
  "response": "Thank you for your message. How can I help you today?",
  "status": "success"
}
```

## Customization

```dart
ChatWidget(
  title: 'Customer Support',
  primaryColor: Colors.teal,
  userMessageColor: Colors.blue,
  botMessageColor: Colors.grey[300],
  maxWidth: 1000,
)
```

## Error Handling

The package handles errors gracefully:
- Missing configuration shows error in chat
- Network errors display in chat
- Invalid responses show error message

## Storage

Configuration is persisted using `shared_preferences`:
- Survives app restarts
- Cleared with `ChattyClientApp.clearConfiguration()`
- Can be retrieved with getter methods

## Security Best Practices

1. **Never commit `.env` files** - Already in `.gitignore`
2. **Use environment variables** for production deployments
3. **Validate credentials** on your backend
4. **Use HTTPS** for production APIs

## Testing

Run the example app:

```bash
cd example
flutter run
```

For web:
```bash
cd example
flutter run -d chrome
```

## Troubleshooting

### Issue: "Integration key is required"
**Solution**: Call `ChattyClientApp.configure()` or pass credentials to widget

### Issue: ".env file not found"
**Solution**: Create `.env` file and add to `pubspec.yaml` assets

### Issue: "Failed to send message"
**Solution**: Check that your API endpoint is running and accessible

### Issue: Web app not reading .env
**Solution**: Ensure you called `ChattyClientApp.initialize()` before configuration
