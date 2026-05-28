//
//  NativeContextMenuFactory.swift
//  flutter_native_ui_kit
//

import Flutter

final class NativeContextMenuFactory: BaseViewFactory {
    override func create(
        withFrame frame: CGRect,
        viewIdentifier viewId: Int64,
        arguments args: Any?
    ) -> FlutterPlatformView {
        if #available(iOS 13.0, *) {
            return NativeContextMenuView(
                frame: frame,
                viewId: viewId,
                args: args,
                messenger: messenger
            )
        } else {
            // Fallback for iOS < 13 (shouldn't happen given min deployment target)
            return NativeContextMenuFallback(
                frame: frame,
                viewId: viewId,
                args: args,
                messenger: messenger
            )
        }
    }
}

private class NativeContextMenuFallback: NSObject, FlutterPlatformView {
    private let rootView: UIView

    init(frame: CGRect, viewId: Int64, args: Any?, messenger: FlutterBinaryMessenger) {
        self.rootView = UIView(frame: frame)
        super.init()
    }

    func view() -> UIView {
        return rootView
    }
}
