//
//  NativeProgressView.swift
//  flutter_native_ui_kit
//

import UIKit
import Flutter

final class NativeProgressView: NSObject, FlutterPlatformView {

    private let channel: FlutterMethodChannel
    private let rootView: UIView
    private let progressView = UIProgressView(progressViewStyle: .default)

    init(
        frame: CGRect,
        viewId: Int64,
        args: Any?,
        messenger: FlutterBinaryMessenger
    ) {
        self.channel = FlutterMethodChannel(
            name: ChannelName.of(MethodName.NATIVE_PROGRESS_VIEW.withId(viewId)),
            binaryMessenger: messenger
        )

        self.rootView = UIView(frame: frame)

        super.init()

        setup(args)
        embedProgressView()
        bindChannel()
    }

    private func setup(_ args: Any?) {
        rootView.backgroundColor = .clear

        guard let args = args as? [String: Any] else { return }

        let progress = args["progress"] as? Double ?? 0.0
        progressView.setProgress(Float(progress), animated: false)

        if let tintColorHex = args["progressTintColor"] as? Int {
            progressView.progressTintColor = UIColor(hex: tintColorHex)
        }

        if let trackColorHex = args["trackTintColor"] as? Int {
            progressView.trackTintColor = UIColor(hex: trackColorHex)
        }
    }

    private func embedProgressView() {
        progressView.translatesAutoresizingMaskIntoConstraints = false
        rootView.addSubview(progressView)

        NSLayoutConstraint.activate([
            progressView.leadingAnchor.constraint(equalTo: rootView.leadingAnchor),
            progressView.trailingAnchor.constraint(equalTo: rootView.trailingAnchor),
            progressView.centerYAnchor.constraint(equalTo: rootView.centerYAnchor)
        ])
    }

    private func bindChannel() {
        channel.setMethodCallHandler { [weak self] (call, result) in
            switch call.method {
            case "updateProgress":
                if let progress = call.arguments as? Double {
                    self?.progressView.setProgress(Float(progress), animated: true)
                }
                result(nil)
            default:
                result(FlutterMethodNotImplemented)
            }
        }
    }

    func view() -> UIView {
        return rootView
    }
}
