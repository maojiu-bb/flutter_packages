//
//  NativeShareSheetView.swift
//  flutter_native_ui_kit
//

import Foundation
import Flutter
import UIKit

class NativeShareSheetView: NSObject, FlutterPlugin {

    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: ChannelName.of(MethodName.NATIVE_SHARE_SHEET),
            binaryMessenger: registrar.messenger()
        )
        let instance = NativeShareSheetView()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case MethodName.NATIVE_SHARE_SHEET:
            guard let args = call.arguments as? [String: Any],
                  let text = args["text"] as? String else {
                result(FlutterError(code: "ARGUMENTS_ERROR", message: "text is required", details: nil))
                return
            }

            let subject = args["subject"] as? String
            let urls = args["urls"] as? [String]

            var items: [Any] = [text]

            if let urls = urls {
                for urlString in urls {
                    if let url = URL(string: urlString) {
                        items.append(url)
                    }
                }
            }

            let activityVC = UIActivityViewController(
                activityItems: items,
                applicationActivities: nil
            )

            if let subject = subject {
                activityVC.setValue(subject, forKey: "subject")
            }

            activityVC.completionWithItemsHandler = { _, completed, _, _ in
                result(completed)
            }

            if let topVC = UIApplication.shared.topViewController() {
                // iPad requires a sourceView for popover presentation
                if let popover = activityVC.popoverPresentationController {
                    popover.sourceView = topVC.view
                    popover.sourceRect = CGRect(
                        x: topVC.view.bounds.midX,
                        y: topVC.view.bounds.midY,
                        width: 0,
                        height: 0
                    )
                    popover.permittedArrowDirections = []
                }
                topVC.present(activityVC, animated: true)
            } else {
                result(FlutterError(code: "VIEW_CONTROLLER_ERROR", message: "top view controller is not found", details: nil))
            }

        default:
            result(FlutterMethodNotImplemented)
        }
    }
}
