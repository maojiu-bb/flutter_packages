//
//  NativeSearchBarView.swift
//  flutter_native_ui_kit
//

import UIKit
import Flutter

final class NativeSearchBarView: NSObject, FlutterPlatformView {

    private let channel: FlutterMethodChannel
    private let rootView: UIView
    private let searchBar = UISearchBar()

    init(
        frame: CGRect,
        viewId: Int64,
        args: Any?,
        messenger: FlutterBinaryMessenger
    ) {
        self.channel = FlutterMethodChannel(
            name: ChannelName.of(MethodName.NATIVE_SEARCH_BAR.withId(viewId)),
            binaryMessenger: messenger
        )

        self.rootView = UIView(frame: frame)

        super.init()

        setup(args)
        embedSearchBar()
    }

    private func setup(_ args: Any?) {
        rootView.backgroundColor = .clear

        searchBar.delegate = self
        searchBar.searchBarStyle = .minimal

        guard let args = args as? [String: Any] else { return }

        if let placeholder = args["placeholder"] as? String {
            searchBar.placeholder = placeholder
        }

        if let text = args["text"] as? String {
            searchBar.text = text
        }

        if let tintColorHex = args["tintColor"] as? Int {
            searchBar.tintColor = UIColor(hex: tintColorHex)
        }

        if let showsCancel = args["showsCancelButton"] as? Bool {
            searchBar.showsCancelButton = showsCancel
        }
    }

    private func embedSearchBar() {
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        rootView.addSubview(searchBar)

        NSLayoutConstraint.activate([
            searchBar.leadingAnchor.constraint(equalTo: rootView.leadingAnchor),
            searchBar.trailingAnchor.constraint(equalTo: rootView.trailingAnchor),
            searchBar.topAnchor.constraint(equalTo: rootView.topAnchor),
            searchBar.bottomAnchor.constraint(equalTo: rootView.bottomAnchor)
        ])
    }

    func view() -> UIView {
        return rootView
    }
}

extension NativeSearchBarView: UISearchBarDelegate {

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        channel.invokeMethod("onTextChanged", arguments: searchText)
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        channel.invokeMethod("onSearchSubmitted", arguments: searchBar.text ?? "")
        searchBar.resignFirstResponder()
    }

    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        channel.invokeMethod("onCancel", arguments: nil)
        searchBar.text = ""
        searchBar.resignFirstResponder()
    }
}
