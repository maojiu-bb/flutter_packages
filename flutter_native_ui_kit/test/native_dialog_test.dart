import 'package:flutter/services.dart';
import 'package:flutter_native_ui_kit/widgets/native_action_sheet.dart';
import 'package:flutter_native_ui_kit/widgets/native_alert.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const sheet = MethodChannel('flutter_native_ui_kit/NATIVE_ACTION_SHEET');
  const alert = MethodChannel('flutter_native_ui_kit/NATIVE_ALERT');

  tearDown(() {
    messenger.setMockMethodCallHandler(sheet, null);
    messenger.setMockMethodCallHandler(alert, null);
  });

  test('sheet resolves a selected key to the original cell', () async {
    final edit = ActionSheetCell(label: 'Edit', key: 'edit');
    final results = <ActionSheetCell?>[];
    messenger.setMockMethodCallHandler(sheet, (call) async {
      expect(call.method, 'NATIVE_ACTION_SHEET');
      expect(call.arguments['cancelText'], isNull);
      return 'edit';
    });

    await NativeActionSheet.show(
        title: 'Options', cells: [edit], onResult: results.add);
    expect(results, [same(edit)]);
  });

  test('sheet reports cancellation once and preserves the cancel label',
      () async {
    final results = <ActionSheetCell?>[];
    messenger.setMockMethodCallHandler(sheet, (call) async {
      expect(call.arguments['cancelText'], 'Back');
      return null;
    });

    await NativeActionSheet.show(
      title: 'Options',
      cells: [ActionSheetCell(label: 'Edit', key: 'edit')],
      cancelText: 'Back',
      onResult: results.add,
    );
    expect(results, [null]);
  });

  test('alert maps default confirmation and cancel-only responses', () async {
    final results = <AlertResult>[];
    messenger.setMockMethodCallHandler(alert, (call) async {
      expect(call.method, 'NATIVE_ALERT');
      return call.arguments['cancelText'] == null;
    });

    await NativeAlert.show(title: 'Done', onResult: results.add);
    await NativeAlert.show(
        title: 'Continue?', cancelText: 'Back', onResult: results.add);
    expect(results, [AlertResult.confirm, AlertResult.cancel]);
  });
}
