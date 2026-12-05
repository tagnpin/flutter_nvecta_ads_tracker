import 'package:flutter/material.dart';
import 'package:flutter_nvecta_ads_tracker/flutter_nvecta_ads_tracker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isRequesting = false;
  String? _statusMessage;

  Future<void> _requestTrackingAuthorization() async {
    if (_isRequesting) return;

    setState(() {
      _isRequesting = true;
      _statusMessage = null;
    });

    String message;
    try {
      final status = await NvectaAdsTracker.shared
          .requestTrackingAuthorization();
      message = 'Tracking status: $status';
    } catch (error) {
      debugPrint('Failed to request tracking authorization: $error');
      message = 'Unable to request tracking authorization.';
    }

    if (!mounted) return;

    setState(() {
      _isRequesting = false;
      _statusMessage = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('NVECTA Ads Tracker')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FilledButton(
                  onPressed: _isRequesting
                      ? null
                      : _requestTrackingAuthorization,
                  child: Text(
                    _isRequesting
                        ? 'Requesting…'
                        : 'Request tracking authorization',
                  ),
                ),
                if (_statusMessage case final message?)
                  Text(message, textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
