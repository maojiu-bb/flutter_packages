//
//  NativeContextMenuView.swift
//  flutter_native_ui_kit
//

import UIKit
import Flutter

@available(iOS 13.0, *)
final class NativeContextMenuView: NSObject, FlutterPlatformView {

    private let channel: FlutterMethodChannel
    private let rootView: UIView
    private var menuItems: [[String: Any]] = []

    init(
        frame: CGRect,
        viewId: Int64,
        args: Any?,
        messenger: FlutterBinaryMessenger
    ) {
        self.channel = FlutterMethodChannel(
            name: ChannelName.of(MethodName.NATIVE_CONTEXT_MENU.withId(viewId)),
            binaryMessenger: messenger
        )

        self.rootView = UIView(frame: frame)

        super.init()

        setup(args)
        addInteraction()
    }

    private func setup(_ args: Any?) {
        rootView.backgroundColor = UIColor.secondarySystemBackground
        rootView.layer.cornerRadius = 12

        guard let args = args as? [String: Any] else { return }

        menuItems = args["items"] as? [[String: Any]] ?? []

        if let tintColorHex = args["tintColor"] as? Int {
            rootView.tintColor = UIColor(hex: tintColorHex)
        }

        let placeholderLabel = UILabel()
        placeholderLabel.text = "Long Press"
        placeholderLabel.textAlignment = .center
        placeholderLabel.textColor = .secondaryLabel
        placeholderLabel.translatesAutoresizingMaskIntoConstraints = false
        rootView.addSubview(placeholderLabel)

        NSLayoutConstraint.activate([
            placeholderLabel.centerXAnchor.constraint(equalTo: rootView.centerXAnchor),
            placeholderLabel.centerYAnchor.constraint(equalTo: rootView.centerYAnchor)
        ])
    }

    private func addInteraction() {
        let interaction = UIContextMenuInteraction(delegate: self)
        rootView.addInteraction(interaction)
    }

    func view() -> UIView {
        return rootView
    }
}

@available(iOS 13.0, *)
extension NativeContextMenuView: UIContextMenuInteractionDelegate {

    func contextMenuInteraction(
        _ interaction: UIContextMenuInteraction,
        configurationForMenuAtLocation location: CGPoint
    ) -> UIContextMenuConfiguration? {
        return UIContextMenuConfiguration(
            identifier: nil,
            previewProvider: nil
        ) { [weak self] _ -> UIMenu? in
            guard let self = self else { return nil }

            let actions = self.menuItems.compactMap { item -> UIAction? in
                guard let label = item["label"] as? String,
                      let key = item["key"] as? String else { return nil }

                let symbolName = item["symbol"] as? String
                let isDestructive = item["isDestructive"] as? Bool ?? false

                let image = symbolName.flatMap { UIImage(systemName: $0) }

                let attributes: UIMenuElement.Attributes = isDestructive ? .destructive : []

                return UIAction(
                    title: label,
                    image: image,
                    attributes: attributes
                ) { [weak self] _ in
                    self?.channel.invokeMethod(
                        MethodName.NATIVE_CONTEXT_MENU,
                        arguments: key
                    )
                }
            }

            return UIMenu(title: "", children: actions)
        }
    }
}
