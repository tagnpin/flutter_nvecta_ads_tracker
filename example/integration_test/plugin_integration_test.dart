import 'package:flutter_nvecta_ads_tracker/flutter_nvecta_ads_tracker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Synchronizes tracking status through the native plugin', (
    tester,
  ) async {
    await NvectaAdsTracker.shared.syncTrackingStatus();
  });
}
