import 'package:flutter/services.dart';
import 'package:flutter_native_ui_kit/channel/channel_name.dart';
import 'package:flutter_native_ui_kit/channel/method_name.dart';

class NativeShareSheet {
  static final MethodChannel _channel =
      MethodChannel(ChannelName.of(MethodName.NATIVE_SHARE_SHEET));

  static Future<void> show({
    required String text,
    String? subject,
    List<String>? urls,
    required Function(bool) onResult,
  }) async {
    final result = await _channel.invokeMethod<bool>(
      MethodName.NATIVE_SHARE_SHEET,
      {
        "text": text,
        "subject": subject,
        "urls": urls,
      },
    );

    onResult(result == true);
  }
}
