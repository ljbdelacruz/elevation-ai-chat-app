import 'package:flutter_test/flutter_test.dart';
import 'package:chatty_client_app/chatty_client_app.dart';

void main() {
  test('ChattyClientApp configuration test', () async {
    // Test configuration
    await ChattyClientApp.configure(
      integrationKey: 'test_key',
      partnerCustomerId: 'test_customer',
      baseUrl: 'http://localhost:3000',
    );

    // Verify configuration was saved
    final integrationKey = await ChattyClientApp.getIntegrationKey();
    final partnerCustomerId = await ChattyClientApp.getPartnerCustomerId();
    final baseUrl = await ChattyClientApp.getBaseUrl();

    expect(integrationKey, 'test_key');
    expect(partnerCustomerId, 'test_customer');
    expect(baseUrl, 'http://localhost:3000');

    // Test clearing configuration
    await ChattyClientApp.clearConfiguration();
    final clearedKey = await ChattyClientApp.getIntegrationKey();
    expect(clearedKey, null);
  });
}
