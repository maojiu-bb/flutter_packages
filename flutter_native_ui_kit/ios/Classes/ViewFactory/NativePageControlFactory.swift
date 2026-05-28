//
//  NativePageControlFactory.swift
//  flutter_native_ui_kit
//

import Flutter

final class NativePageControlFactory: BaseViewFactory {
    override func create(
        withFrame frame: CGRect,
        viewIdentifier viewId: Int64,
        arguments args: Any?
    ) -> FlutterPlatformView {
        return NativePageControlView(
            frame: frame,
            viewId: viewId,
            args: args,
            messenger: messenger
        )
    }
}
