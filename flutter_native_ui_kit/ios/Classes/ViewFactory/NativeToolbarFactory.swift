//
//  NativeToolbarFactory.swift
//  flutter_native_ui_kit
//

import Flutter

final class NativeToolbarFactory: BaseViewFactory {
    override func create(
        withFrame frame: CGRect,
        viewIdentifier viewId: Int64,
        arguments args: Any?
    ) -> FlutterPlatformView {
        return NativeToolbarView(
            frame: frame,
            viewId: viewId,
            args: args,
            messenger: messenger
        )
    }
}
