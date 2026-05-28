//
//  NativeActivityIndicatorFactory.swift
//  flutter_native_ui_kit
//

import Flutter

final class NativeActivityIndicatorFactory: BaseViewFactory {
    override func create(
        withFrame frame: CGRect,
        viewIdentifier viewId: Int64,
        arguments args: Any?
    ) -> FlutterPlatformView {
        return NativeActivityIndicator(
            frame: frame,
            viewId: viewId,
            args: args,
            messenger: messenger
        )
    }
}
