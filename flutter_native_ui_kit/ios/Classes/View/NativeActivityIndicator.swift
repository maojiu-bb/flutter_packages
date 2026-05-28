//
//  NativeActivityIndicator.swift
//  flutter_native_ui_kit
//

import UIKit
import Flutter

final class NativeActivityIndicator: NSObject, FlutterPlatformView {

    private let channel: FlutterMethodChannel
    private let rootView: UIView
    private var activityIndicator: UIActivityIndicatorView!

    init(
        frame: CGRect,
        viewId: Int64,
        args: Any?,
        messenger: FlutterBinaryMessenger
    ) {
        self.channel = FlutterMethodChannel(
            name: ChannelName.of(MethodName.NATIVE_ACTIVITY_INDICATOR.withId(viewId)),
            binaryMessenger: messenger
        )

        self.rootView = UIView(frame: frame)

        super.init()

        setup(args)
        embedIndicator()
    }

    private func setup(_ args: Any?) {
        rootView.backgroundColor = .clear

        let style: UIActivityIndicatorView.Style
        let animating: Bool
        let hidesWhenStopped: Bool

        if let args = args as? [String: Any] {
            let styleStr = args["style"] as? String ?? "large"
            switch styleStr {
            case "medium":
                style = .medium
            case "small":
                style = .medium
            default:
                style = .large
            }

            animating = args["animating"] as? Bool ?? true
            hidesWhenStopped = args["hidesWhenStopped"] as? Bool ?? true

            activityIndicator = UIActivityIndicatorView(style: style)

            if let colorHex = args["color"] as? Int {
                activityIndicator.color = UIColor(hex: colorHex)
            }
        } else {
            style = .large
            animating = true
            hidesWhenStopped = true
            activityIndicator = UIActivityIndicatorView(style: style)
        }

        activityIndicator.hidesWhenStopped = hidesWhenStopped

        if animating {
            activityIndicator.startAnimating()
        } else {
            activityIndicator.stopAnimating()
        }
    }

    private func embedIndicator() {
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        rootView.addSubview(activityIndicator)

        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: rootView.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: rootView.centerYAnchor)
        ])
    }

    func view() -> UIView {
        return rootView
    }
}
