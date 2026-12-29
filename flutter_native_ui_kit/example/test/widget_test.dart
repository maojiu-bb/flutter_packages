import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_ui_kit_example/pages/home_page.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the home page opens a sheet without a custom cancel label',
      (tester) async {
    const channel = MethodChannel('flutter_native_ui_kit/NATIVE_ACTION_SHEET');
    final messenger = tester.binding.defaultBinaryMessenger;
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.tap(find.text('Native Action Sheet'));
    await tester.pump();

    expect(calls.single.method, 'NATIVE_ACTION_SHEET');
    expect(calls.single.arguments['cancelText'], isNull);
    expect(calls.single.arguments['cells'], hasLength(3));
  });
}
