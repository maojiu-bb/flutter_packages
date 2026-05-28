import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_kit/channel/channel_name.dart';
import 'package:flutter_native_ui_kit/channel/method_name.dart';
import 'package:flutter_native_ui_kit/common/view_type.dart';

class NativeSwitch extends StatefulWidget {
  final bool value;
  final Color? activeColor;
  final Color? thumbColor;
  final ValueChanged<bool> onChanged;

  const NativeSwitch({
    super.key,
    this.value = false,
    this.activeColor,
    this.thumbColor,
    required this.onChanged,
  });

  @override
  State<NativeSwitch> createState() => _NativeSwitchState();
}

class _NativeSwitchState extends State<NativeSwitch> {
  MethodChannel? _channel;

  void _onPlatformViewCreated(int id) {
    _channel =
        MethodChannel(ChannelName.of(MethodName.NATIVE_SWITCH.withId(id)));
    _channel!.setMethodCallHandler(_handleMethodCall);
  }

  Future<dynamic> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case MethodName.NATIVE_SWITCH:
        final value = call.arguments as bool;
        widget.onChanged(value);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 51,
      height: 31,
      child: UiKitView(
        viewType: ViewType.NATIVE_SWITCH,
        creationParams: {
          "value": widget.value,
          "activeColor": widget.activeColor?.value,
          "thumbColor": widget.thumbColor?.value,
        },
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: _onPlatformViewCreated,
      ),
    );
  }
}
