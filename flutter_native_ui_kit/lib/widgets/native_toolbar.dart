import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_kit/channel/channel_name.dart';
import 'package:flutter_native_ui_kit/channel/method_name.dart';
import 'package:flutter_native_ui_kit/common/sf_symbol.dart';
import 'package:flutter_native_ui_kit/common/view_type.dart';

class NativeToolbarItem {
  final String? label;
  final SfSymbol? symbol;
  final bool isDestructive;

  NativeToolbarItem({
    this.label,
    this.symbol,
    this.isDestructive = false,
  });

  Map<String, dynamic> toJson() {
    return {
      "label": label,
      "symbol": symbol?.symbol.name,
      "color": isDestructive ? 0xFF3B30 : null,
    };
  }
}

class NativeToolbar extends StatefulWidget {
  final List<NativeToolbarItem> items;
  final Color? tintColor;
  final void Function(int index) onItemPressed;

  const NativeToolbar({
    super.key,
    required this.items,
    this.tintColor,
    required this.onItemPressed,
  });

  @override
  State<NativeToolbar> createState() => _NativeToolbarState();
}

class _NativeToolbarState extends State<NativeToolbar> {
  MethodChannel? _channel;

  void _onPlatformViewCreated(int id) {
    _channel =
        MethodChannel(ChannelName.of(MethodName.NATIVE_TOOLBAR.withId(id)));
    _channel!.setMethodCallHandler(_handleMethodCall);
  }

  Future<dynamic> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case MethodName.NATIVE_TOOLBAR:
        final index = call.arguments as int;
        widget.onItemPressed(index);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return SizedBox(
      height: 44 + bottomInset,
      child: UiKitView(
        viewType: ViewType.NATIVE_TOOLBAR,
        creationParams: {
          "items": widget.items.map((item) => item.toJson()).toList(),
          "tintColor": widget.tintColor?.value,
          "bottomInset": bottomInset,
        },
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: _onPlatformViewCreated,
      ),
    );
  }
}
