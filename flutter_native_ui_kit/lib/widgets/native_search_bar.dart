import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_kit/channel/channel_name.dart';
import 'package:flutter_native_ui_kit/channel/method_name.dart';
import 'package:flutter_native_ui_kit/common/view_type.dart';

class NativeSearchBar extends StatefulWidget {
  final String? placeholder;
  final String? text;
  final Color? tintColor;
  final bool showsCancelButton;
  final ValueChanged<String>? onTextChanged;
  final ValueChanged<String>? onSearchSubmitted;
  final VoidCallback? onCancelButtonTapped;

  const NativeSearchBar({
    super.key,
    this.placeholder,
    this.text,
    this.tintColor,
    this.showsCancelButton = false,
    this.onTextChanged,
    this.onSearchSubmitted,
    this.onCancelButtonTapped,
  });

  @override
  State<NativeSearchBar> createState() => _NativeSearchBarState();
}

class _NativeSearchBarState extends State<NativeSearchBar> {
  MethodChannel? _channel;

  void _onPlatformViewCreated(int id) {
    _channel = MethodChannel(
        ChannelName.of(MethodName.NATIVE_SEARCH_BAR.withId(id)));
    _channel!.setMethodCallHandler(_handleMethodCall);
  }

  Future<dynamic> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'onTextChanged':
        final text = call.arguments as String? ?? '';
        widget.onTextChanged?.call(text);
        break;
      case 'onSearchSubmitted':
        final text = call.arguments as String? ?? '';
        widget.onSearchSubmitted?.call(text);
        break;
      case 'onCancel':
        widget.onCancelButtonTapped?.call();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: UiKitView(
        viewType: ViewType.NATIVE_SEARCH_BAR,
        creationParams: {
          "placeholder": widget.placeholder,
          "text": widget.text,
          "tintColor": widget.tintColor?.value,
          "showsCancelButton": widget.showsCancelButton,
        },
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: _onPlatformViewCreated,
      ),
    );
  }
}
