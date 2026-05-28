import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_native_ui_kit/channel/channel_name.dart';
import 'package:flutter_native_ui_kit/channel/method_name.dart';
import 'package:flutter_native_ui_kit/common/sf_symbol.dart';
import 'package:flutter_native_ui_kit/common/view_type.dart';

class ContextMenuItem {
  final String label;
  final String key;
  final SfSymbol? symbol;
  final bool isDestructive;

  ContextMenuItem({
    required this.label,
    required this.key,
    this.symbol,
    this.isDestructive = false,
  });

  Map<String, dynamic> toJson() {
    return {
      "label": label,
      "key": key,
      "symbol": symbol?.symbol.name,
      "isDestructive": isDestructive,
    };
  }
}

class NativeContextMenu extends StatefulWidget {
  final List<ContextMenuItem> items;
  final Color? tintColor;
  final double? width;
  final double? height;
  final Function(String key) onItemSelected;

  const NativeContextMenu({
    super.key,
    required this.items,
    this.tintColor,
    this.width,
    this.height,
    required this.onItemSelected,
  });

  @override
  State<NativeContextMenu> createState() => _NativeContextMenuState();
}

class _NativeContextMenuState extends State<NativeContextMenu> {
  MethodChannel? _channel;

  void _onPlatformViewCreated(int id) {
    _channel = MethodChannel(
        ChannelName.of(MethodName.NATIVE_CONTEXT_MENU.withId(id)));
    _channel!.setMethodCallHandler(_handleMethodCall);
  }

  Future<dynamic> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case MethodName.NATIVE_CONTEXT_MENU:
        final key = call.arguments as String;
        widget.onItemSelected(key);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: UiKitView(
        viewType: ViewType.NATIVE_CONTEXT_MENU,
        creationParams: {
          "items": widget.items.map((item) => item.toJson()).toList(),
          "tintColor": widget.tintColor?.value,
        },
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: _onPlatformViewCreated,
      ),
    );
  }
}
