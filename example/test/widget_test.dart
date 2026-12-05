import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_nvecta_ads_tracker_example/main.dart';

void main() {
  const channel = MethodChannel('flutter_nvecta_ads_tracker');
  final button = find.byType(FilledButton);

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  testWidgets('Requests authorization once and shows the returned status', (
    tester,
  ) async {
    final response = Completer<String>();
    final calls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) {
      calls.add(call.method);
      return response.future;
    });

    await tester.pumpWidget(const MyApp());
    expect(calls, isEmpty);

    await tester.tap(button);
    await tester.pump();
    expect(tester.widget<FilledButton>(button).onPressed, isNull);

    response.complete('authorized');
    await tester.pumpAndSettle();
    expect(calls, ['requestTrackingAuthorization']);
    expect(find.text('Tracking status: authorized'), findsOneWidget);
    expect(tester.widget<FilledButton>(button).onPressed, isNotNull);
  });

  testWidgets('Shows channel errors and allows retrying', (tester) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      throw PlatformException(code: 'request_failed');
    });

    await tester.pumpWidget(const MyApp());
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(
      find.text('Unable to request tracking authorization.'),
      findsOneWidget,
    );
    expect(tester.widget<FilledButton>(button).onPressed, isNotNull);
  });
}
