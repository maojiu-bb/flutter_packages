import 'package:flutter/services.dart';
import 'package:flutter_native_ui_kit/channel/channel_name.dart';
import 'package:flutter_native_ui_kit/channel/method_name.dart';

enum DatePickerMode { date, time, dateTime, countdownTimer }

class NativeDatePicker {
  static final MethodChannel _channel =
      MethodChannel(ChannelName.of(MethodName.NATIVE_DATE_PICKER));

  static Future<void> show({
    required Function(DateTime) onConfirm,
    Function()? onCancel,
    DatePickerMode mode = DatePickerMode.date,
    DateTime? initialDate,
    DateTime? minimumDate,
    DateTime? maximumDate,
    String? title,
    String? confirmText,
    String? cancelText,
  }) async {
    String modeString;
    switch (mode) {
      case DatePickerMode.date:
        modeString = 'date';
        break;
      case DatePickerMode.time:
        modeString = 'time';
        break;
      case DatePickerMode.dateTime:
        modeString = 'dateTime';
        break;
      case DatePickerMode.countdownTimer:
        modeString = 'countdownTimer';
        break;
    }

    final result = await _channel.invokeMethod<String>(
      MethodName.NATIVE_DATE_PICKER,
      {
        "mode": modeString,
        "initialDate": initialDate?.toIso8601String(),
        "minimumDate": minimumDate?.toIso8601String(),
        "maximumDate": maximumDate?.toIso8601String(),
        "title": title,
        "confirmText": confirmText,
        "cancelText": cancelText,
      },
    );

    if (result == null) {
      onCancel?.call();
    } else {
      onConfirm(DateTime.parse(result));
    }
  }
}
