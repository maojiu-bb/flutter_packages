//
//  NativeSwitchView.swift
//  flutter_native_ui_kit
//

import UIKit
import Flutter

final class NativeSwitchView: NSObject, FlutterPlatformView {

    private let channel: FlutterMethodChannel
    private let rootView: UIView
    private let switchControl = UISwitch()

    init(
        frame: CGRect,
        viewId: Int64,
        args: Any?,
        messenger: FlutterBinaryMessenger
    ) {
        self.channel = FlutterMethodChannel(
            name: ChannelName.of(MethodName.NATIVE_SWITCH.withId(viewId)),
            binaryMessenger: messenger
        )

        self.rootView = UIView(frame: frame)

        super.init()

        setup(args)
        embedSwitch()
    }

    private func setup(_ args: Any?) {
        rootView.backgroundColor = .clear

        guard let args = args as? [String: Any] else { return }

        let value = args["value"] as? Bool ?? false
        switchControl.isOn = value

        if let activeColorHex = args["activeColor"] as? Int {
            switchControl.onTintColor = UIColor(hex: activeColorHex)
        }

        if let thumbColorHex = args["thumbColor"] as? Int {
            switchControl.thumbTintColor = UIColor(hex: thumbColorHex)
        }

        switchControl.addTarget(
            self,
            action: #selector(switchChanged),
            for: .valueChanged
        )
    }

    private func embedSwitch() {
        switchControl.translatesAutoresizingMaskIntoConstraints = false
        rootView.addSubview(switchControl)

        NSLayoutConstraint.activate([
            switchControl.centerXAnchor.constraint(equalTo: rootView.centerXAnchor),
            switchControl.centerYAnchor.constraint(equalTo: rootView.centerYAnchor)
        ])
    }

    @objc private func switchChanged() {
        channel.invokeMethod(
            MethodName.NATIVE_SWITCH,
            arguments: switchControl.isOn
        )
    }

    func view() -> UIView {
        return rootView
    }
}
