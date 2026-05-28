import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_kit/channel/channel_name.dart';
import 'package:flutter_native_ui_kit/channel/method_name.dart';
import 'package:flutter_native_ui_kit/common/view_type.dart';

class NativeSegmentedControl extends StatefulWidget {
  final List<String> segments;
  final int selectedIndex;
  final Color? selectedTintColor;
  final ValueChanged<int> onValueChanged;

  const NativeSegmentedControl({
    super.key,
    required this.segments,
    this.selectedIndex = 0,
    this.selectedTintColor,
    required this.onValueChanged,
  });

  @override
  State<NativeSegmentedControl> createState() => _NativeSegmentedControlState();
}

class _NativeSegmentedControlState extends State<NativeSegmentedControl> {
  MethodChannel? _channel;

  void _onPlatformViewCreated(int id) {
    _channel = MethodChannel(
        ChannelName.of(MethodName.NATIVE_SEGMENTED_CONTROL.withId(id)));
    _channel!.setMethodCallHandler(_handleMethodCall);
  }

  Future<dynamic> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case MethodName.NATIVE_SEGMENTED_CONTROL:
        final index = call.arguments as int;
        widget.onValueChanged(index);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: UiKitView(
        viewType: ViewType.NATIVE_SEGMENTED_CONTROL,
        creationParams: {
          "segments": widget.segments,
          "selectedIndex": widget.selectedIndex,
          "selectedTintColor": widget.selectedTintColor?.value,
        },
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: _onPlatformViewCreated,
      ),
    );
  }
}
