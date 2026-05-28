//
//  NativeDatePickerView.swift
//  flutter_native_ui_kit
//

import Foundation
import Flutter
import UIKit

class NativeDatePickerView: NSObject, FlutterPlugin {

    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(
            name: ChannelName.of(MethodName.NATIVE_DATE_PICKER),
            binaryMessenger: registrar.messenger()
        )
        let instance = NativeDatePickerView()
        registrar.addMethodCallDelegate(instance, channel: channel)
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case MethodName.NATIVE_DATE_PICKER:
            guard let args = call.arguments as? [String: Any] else {
                result(FlutterError(code: "ARGUMENTS_ERROR", message: "arguments error", details: nil))
                return
            }

            let modeStr = args["mode"] as? String ?? "date"
            let title = args["title"] as? String
            let confirmText = args["confirmText"] as? String ?? "Confirm"
            let cancelText = args["cancelText"] as? String ?? "Cancel"

            let datePicker = UIDatePicker()
            if #available(iOS 13.4, *) {
                datePicker.preferredDatePickerStyle = .wheels
            }

            switch modeStr {
            case "time":
                datePicker.datePickerMode = .time
            case "dateTime":
                datePicker.datePickerMode = .dateAndTime
            case "countdownTimer":
                datePicker.datePickerMode = .countDownTimer
            default:
                datePicker.datePickerMode = .date
            }

            if let initialStr = args["initialDate"] as? String,
               let initialDate = ISO8601DateFormatter().date(from: initialStr) {
                datePicker.date = initialDate
            }

            if let minStr = args["minimumDate"] as? String,
               let minDate = ISO8601DateFormatter().date(from: minStr) {
                datePicker.minimumDate = minDate
            }

            if let maxStr = args["maximumDate"] as? String,
               let maxDate = ISO8601DateFormatter().date(from: maxStr) {
                datePicker.maximumDate = maxDate
            }

            let alert = UIAlertController(
                title: title,
                message: "\n\n\n\n\n\n\n\n\n\n",
                preferredStyle: .actionSheet
            )

            datePicker.translatesAutoresizingMaskIntoConstraints = false
            alert.view.addSubview(datePicker)

            NSLayoutConstraint.activate([
                datePicker.leadingAnchor.constraint(equalTo: alert.view.leadingAnchor, constant: 16),
                datePicker.trailingAnchor.constraint(equalTo: alert.view.trailingAnchor, constant: -16),
                datePicker.topAnchor.constraint(equalTo: alert.view.topAnchor, constant: 50),
                datePicker.heightAnchor.constraint(equalToConstant: 200)
            ])

            let confirmAction = UIAlertAction(title: confirmText, style: .default) { _ in
                let formatter = ISO8601DateFormatter()
                result(formatter.string(from: datePicker.date))
            }
            alert.addAction(confirmAction)

            let cancelAction = UIAlertAction(title: cancelText, style: .cancel) { _ in
                result(nil)
            }
            alert.addAction(cancelAction)

            if let topVC = UIApplication.shared.topViewController() {
                topVC.present(alert, animated: true)
            } else {
                result(FlutterError(code: "VIEW_CONTROLLER_ERROR", message: "top view controller is not found", details: nil))
            }

        default:
            result(FlutterMethodNotImplemented)
        }
    }
}
