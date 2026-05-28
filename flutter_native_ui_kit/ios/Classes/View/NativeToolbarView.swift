//
//  NativeToolbarView.swift
//  flutter_native_ui_kit
//

import UIKit
import Flutter

final class NativeToolbarView: NSObject, FlutterPlatformView {

    private let channel: FlutterMethodChannel
    private let rootView: UIView
    private let toolbar = UIToolbar()

    init(
        frame: CGRect,
        viewId: Int64,
        args: Any?,
        messenger: FlutterBinaryMessenger
    ) {
        self.channel = FlutterMethodChannel(
            name: ChannelName.of(MethodName.NATIVE_TOOLBAR.withId(viewId)),
            binaryMessenger: messenger
        )

        self.rootView = UIView(frame: frame)

        super.init()

        setup(args)
        embedToolbar()
    }

    private func setup(_ args: Any?) {
        rootView.backgroundColor = .clear

        guard let args = args as? [String: Any] else { return }

        if let tintColorHex = args["tintColor"] as? Int {
            toolbar.tintColor = UIColor(hex: tintColorHex)
        }

        let items = args["items"] as? [[String: Any]] ?? []
        let bottomInset = args["bottomInset"] as? CGFloat ?? 0

        let barButtons = items.enumerated().map { index, item -> UIBarButtonItem in
            let label = item["label"] as? String
            let symbol = item["symbol"] as? String
            let colorHex = item["color"] as? Int

            let image = symbol.flatMap { UIImage(systemName: $0) }

            let uiAction = UIAction { [weak self] (_: UIAction) in
                self?.channel.invokeMethod(
                    MethodName.NATIVE_TOOLBAR,
                    arguments: index
                )
            }

            let barButton: UIBarButtonItem

            if #available(iOS 14.0, *) {
                if let image = image {
                    barButton = UIBarButtonItem(image: image, primaryAction: uiAction)
                } else if let label = label {
                    barButton = UIBarButtonItem(title: label, primaryAction: uiAction)
                } else {
                    barButton = UIBarButtonItem(barButtonSystemItem: .done, target: nil, action: nil)
                }
            } else {
                if let image = image {
                    barButton = UIBarButtonItem(image: image, style: .plain, target: nil, action: nil)
                } else if let label = label {
                    barButton = UIBarButtonItem(title: label, style: .plain, target: nil, action: nil)
                } else {
                    barButton = UIBarButtonItem(barButtonSystemItem: .done, target: nil, action: nil)
                }
            }

            if let colorHex = colorHex {
                barButton.tintColor = UIColor(hex: colorHex)
            }

            return barButton
        }

        toolbar.items = barButtons

        let appearance = UIToolbarAppearance()
        appearance.configureWithDefaultBackground()
        toolbar.standardAppearance = appearance
        if #available(iOS 15.0, *) {
            toolbar.scrollEdgeAppearance = appearance
        }
    }

    private func embedToolbar() {
        toolbar.translatesAutoresizingMaskIntoConstraints = false
        rootView.addSubview(toolbar)

        NSLayoutConstraint.activate([
            toolbar.leadingAnchor.constraint(equalTo: rootView.leadingAnchor),
            toolbar.trailingAnchor.constraint(equalTo: rootView.trailingAnchor),
            toolbar.topAnchor.constraint(equalTo: rootView.topAnchor),
            toolbar.bottomAnchor.constraint(equalTo: rootView.bottomAnchor)
        ])
    }

    func view() -> UIView {
        return rootView
    }
}
