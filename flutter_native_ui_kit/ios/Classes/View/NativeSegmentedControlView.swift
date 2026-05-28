//
//  NativeSegmentedControlView.swift
//  flutter_native_ui_kit
//

import UIKit
import Flutter

final class NativeSegmentedControlView: NSObject, FlutterPlatformView {

    private let channel: FlutterMethodChannel
    private let rootView: UIView
    private var segmentedControl: UISegmentedControl!

    init(
        frame: CGRect,
        viewId: Int64,
        args: Any?,
        messenger: FlutterBinaryMessenger
    ) {
        self.channel = FlutterMethodChannel(
            name: ChannelName.of(MethodName.NATIVE_SEGMENTED_CONTROL.withId(viewId)),
            binaryMessenger: messenger
        )

        self.rootView = UIView(frame: frame)

        super.init()

        setup(args)
        embedSegmentedControl()
    }

    private func setup(_ args: Any?) {
        rootView.backgroundColor = .clear

        guard let args = args as? [String: Any] else { return }

        let segments = args["segments"] as? [String] ?? []
        let selectedIndex = args["selectedIndex"] as? Int ?? 0

        segmentedControl = UISegmentedControl(items: segments)

        if let tintColorHex = args["selectedTintColor"] as? Int {
            segmentedControl.selectedSegmentTintColor = UIColor(hex: tintColorHex)
        }

        if selectedIndex >= 0 && selectedIndex < segments.count {
            segmentedControl.selectedSegmentIndex = selectedIndex
        }

        segmentedControl.addTarget(
            self,
            action: #selector(segmentChanged),
            for: .valueChanged
        )
    }

    private func embedSegmentedControl() {
        segmentedControl.translatesAutoresizingMaskIntoConstraints = false
        rootView.addSubview(segmentedControl)

        NSLayoutConstraint.activate([
            segmentedControl.leadingAnchor.constraint(equalTo: rootView.leadingAnchor, constant: 8),
            segmentedControl.trailingAnchor.constraint(equalTo: rootView.trailingAnchor, constant: -8),
            segmentedControl.topAnchor.constraint(equalTo: rootView.topAnchor),
            segmentedControl.bottomAnchor.constraint(equalTo: rootView.bottomAnchor)
        ])
    }

    @objc private func segmentChanged() {
        channel.invokeMethod(
            MethodName.NATIVE_SEGMENTED_CONTROL,
            arguments: segmentedControl.selectedSegmentIndex
        )
    }

    func view() -> UIView {
        return rootView
    }
}
