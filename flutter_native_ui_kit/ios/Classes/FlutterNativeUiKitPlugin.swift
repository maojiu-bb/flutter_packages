import Flutter
import UIKit

public class FlutterNativeUiKitPlugin: NSObject, FlutterPlugin {
    public static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: "flutter_native_ui_kit", binaryMessenger: registrar.messenger())
        let instance = FlutterNativeUiKitPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)

        // Method channel (imperative) components
        NativeAlertView.register(with: registrar)
        NativeActionSheetView.register(with: registrar)
        NativeDatePickerView.register(with: registrar)
        NativeShareSheetView.register(with: registrar)

        // Platform view components
        let nativeTabBarFactory = NativeTabBarViewFactory(messenger: registrar.messenger())
        registrar.register(nativeTabBarFactory, withId: ViewType.NATIVE_TAB_BAR)

        let nativeAppBarFactory = NativeAppBarFactory(messenger: registrar.messenger())
        registrar.register(nativeAppBarFactory, withId: ViewType.NATIVE_APP_BAR)

        let nativeSwitchFactory = NativeSwitchFactory(messenger: registrar.messenger())
        registrar.register(nativeSwitchFactory, withId: ViewType.NATIVE_SWITCH)

        let nativeSegmentedControlFactory = NativeSegmentedControlFactory(messenger: registrar.messenger())
        registrar.register(nativeSegmentedControlFactory, withId: ViewType.NATIVE_SEGMENTED_CONTROL)

        let nativeActivityIndicatorFactory = NativeActivityIndicatorFactory(messenger: registrar.messenger())
        registrar.register(nativeActivityIndicatorFactory, withId: ViewType.NATIVE_ACTIVITY_INDICATOR)

        let nativeProgressViewFactory = NativeProgressViewFactory(messenger: registrar.messenger())
        registrar.register(nativeProgressViewFactory, withId: ViewType.NATIVE_PROGRESS_VIEW)

        let nativePageControlFactory = NativePageControlFactory(messenger: registrar.messenger())
        registrar.register(nativePageControlFactory, withId: ViewType.NATIVE_PAGE_CONTROL)

        let nativeSearchBarFactory = NativeSearchBarFactory(messenger: registrar.messenger())
        registrar.register(nativeSearchBarFactory, withId: ViewType.NATIVE_SEARCH_BAR)

        let nativeToolbarFactory = NativeToolbarFactory(messenger: registrar.messenger())
        registrar.register(nativeToolbarFactory, withId: ViewType.NATIVE_TOOLBAR)

        let nativeContextMenuFactory = NativeContextMenuFactory(messenger: registrar.messenger())
        registrar.register(nativeContextMenuFactory, withId: ViewType.NATIVE_CONTEXT_MENU)
    }
    
    
    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "getPlatformVersion":
            result("iOS " + UIDevice.current.systemVersion)
        default:
            result(FlutterMethodNotImplemented)
        }
    }
}
