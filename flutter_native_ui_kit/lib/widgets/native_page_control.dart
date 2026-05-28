import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_kit/channel/channel_name.dart';
import 'package:flutter_native_ui_kit/channel/method_name.dart';
import 'package:flutter_native_ui_kit/common/view_type.dart';

class NativePageControl extends StatefulWidget {
  final int numberOfPages;
  final int currentPage;
  final Color? pageIndicatorTintColor;
  final Color? currentPageIndicatorTintColor;
  final bool hidesForSinglePage;
  final ValueChanged<int>? onPageChanged;

  const NativePageControl({
    super.key,
    required this.numberOfPages,
    this.currentPage = 0,
    this.pageIndicatorTintColor,
    this.currentPageIndicatorTintColor,
    this.hidesForSinglePage = false,
    this.onPageChanged,
  });

  @override
  State<NativePageControl> createState() => _NativePageControlState();
}

class _NativePageControlState extends State<NativePageControl> {
  MethodChannel? _channel;

  void _onPlatformViewCreated(int id) {
    _channel = MethodChannel(
        ChannelName.of(MethodName.NATIVE_PAGE_CONTROL.withId(id)));
    _channel!.setMethodCallHandler(_handleMethodCall);
  }

  Future<dynamic> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case MethodName.NATIVE_PAGE_CONTROL:
        final page = call.arguments as int;
        widget.onPageChanged?.call(page);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 37,
      child: UiKitView(
        viewType: ViewType.NATIVE_PAGE_CONTROL,
        creationParams: {
          "numberOfPages": widget.numberOfPages,
          "currentPage": widget.currentPage,
          "pageIndicatorTintColor": widget.pageIndicatorTintColor?.value,
          "currentPageIndicatorTintColor":
              widget.currentPageIndicatorTintColor?.value,
          "hidesForSinglePage": widget.hidesForSinglePage,
        },
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: _onPlatformViewCreated,
      ),
    );
  }
}
