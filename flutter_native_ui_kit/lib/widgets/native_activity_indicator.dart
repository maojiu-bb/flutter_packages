import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_kit/channel/channel_name.dart';
import 'package:flutter_native_ui_kit/channel/method_name.dart';
import 'package:flutter_native_ui_kit/common/view_type.dart';

enum ActivityIndicatorStyle { large, medium, small }

class NativeActivityIndicator extends StatefulWidget {
  final bool animating;
  final Color? color;
  final bool hidesWhenStopped;
  final ActivityIndicatorStyle style;

  const NativeActivityIndicator({
    super.key,
    this.animating = true,
    this.color,
    this.hidesWhenStopped = true,
    this.style = ActivityIndicatorStyle.large,
  });

  @override
  State<NativeActivityIndicator> createState() =>
      _NativeActivityIndicatorState();
}

class _NativeActivityIndicatorState extends State<NativeActivityIndicator> {
  MethodChannel? _channel;

  void _onPlatformViewCreated(int id) {
    _channel = MethodChannel(
        ChannelName.of(MethodName.NATIVE_ACTIVITY_INDICATOR.withId(id)));
    _channel!.setMethodCallHandler(_handleMethodCall);
  }

  Future<dynamic> _handleMethodCall(MethodCall call) async {
    // No events expected from this component
  }

  @override
  Widget build(BuildContext context) {
    double size;
    switch (widget.style) {
      case ActivityIndicatorStyle.large:
        size = 37;
        break;
      case ActivityIndicatorStyle.medium:
        size = 27;
        break;
      case ActivityIndicatorStyle.small:
        size = 20;
        break;
    }

    return SizedBox(
      width: size,
      height: size,
      child: UiKitView(
        viewType: ViewType.NATIVE_ACTIVITY_INDICATOR,
        creationParams: {
          "animating": widget.animating,
          "color": widget.color?.value,
          "hidesWhenStopped": widget.hidesWhenStopped,
          "style": widget.style.name,
        },
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: _onPlatformViewCreated,
      ),
    );
  }
}
