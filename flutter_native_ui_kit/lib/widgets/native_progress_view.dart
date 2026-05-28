import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_kit/channel/channel_name.dart';
import 'package:flutter_native_ui_kit/channel/method_name.dart';
import 'package:flutter_native_ui_kit/common/view_type.dart';

class NativeProgressView extends StatefulWidget {
  final double progress;
  final Color? progressTintColor;
  final Color? trackTintColor;

  const NativeProgressView({
    super.key,
    this.progress = 0.0,
    this.progressTintColor,
    this.trackTintColor,
  });

  @override
  State<NativeProgressView> createState() => _NativeProgressViewState();
}

class _NativeProgressViewState extends State<NativeProgressView> {
  MethodChannel? _channel;

  void _onPlatformViewCreated(int id) {
    _channel = MethodChannel(
        ChannelName.of(MethodName.NATIVE_PROGRESS_VIEW.withId(id)));
    _channel!.setMethodCallHandler(_handleMethodCall);
  }

  Future<dynamic> _handleMethodCall(MethodCall call) async {
    // No events expected from this component
  }

  @override
  void didUpdateWidget(NativeProgressView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress && _channel != null) {
      _channel!.invokeMethod('updateProgress', widget.progress);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 4,
      child: UiKitView(
        viewType: ViewType.NATIVE_PROGRESS_VIEW,
        creationParams: {
          "progress": widget.progress,
          "progressTintColor": widget.progressTintColor?.value,
          "trackTintColor": widget.trackTintColor?.value,
        },
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: _onPlatformViewCreated,
      ),
    );
  }
}
