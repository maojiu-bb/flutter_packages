//
//  NativePageControlView.swift
//  flutter_native_ui_kit
//

import UIKit
import Flutter

final class NativePageControlView: NSObject, FlutterPlatformView {

    private let channel: FlutterMethodChannel
    private let rootView: UIView
    private let pageControl = UIPageControl()

    init(
        frame: CGRect,
        viewId: Int64,
        args: Any?,
        messenger: FlutterBinaryMessenger
    ) {
        self.channel = FlutterMethodChannel(
            name: ChannelName.of(MethodName.NATIVE_PAGE_CONTROL.withId(viewId)),
            binaryMessenger: messenger
        )

        self.rootView = UIView(frame: frame)

        super.init()

        setup(args)
        embedPageControl()
    }

    private func setup(_ args: Any?) {
        rootView.backgroundColor = .clear

        guard let args = args as? [String: Any] else { return }

        pageControl.numberOfPages = args["numberOfPages"] as? Int ?? 0
        pageControl.currentPage = args["currentPage"] as? Int ?? 0
        pageControl.hidesForSinglePage = args["hidesForSinglePage"] as? Bool ?? false

        if let tintColorHex = args["pageIndicatorTintColor"] as? Int {
            pageControl.pageIndicatorTintColor = UIColor(hex: tintColorHex)
        }

        if let currentTintColorHex = args["currentPageIndicatorTintColor"] as? Int {
            pageControl.currentPageIndicatorTintColor = UIColor(hex: currentTintColorHex)
        }

        pageControl.addTarget(
            self,
            action: #selector(pageChanged),
            for: .valueChanged
        )
    }

    private func embedPageControl() {
        pageControl.translatesAutoresizingMaskIntoConstraints = false
        rootView.addSubview(pageControl)

        NSLayoutConstraint.activate([
            pageControl.centerXAnchor.constraint(equalTo: rootView.centerXAnchor),
            pageControl.centerYAnchor.constraint(equalTo: rootView.centerYAnchor)
        ])
    }

    @objc private func pageChanged() {
        channel.invokeMethod(
            MethodName.NATIVE_PAGE_CONTROL,
            arguments: pageControl.currentPage
        )
    }

    func view() -> UIView {
        return rootView
    }
}
