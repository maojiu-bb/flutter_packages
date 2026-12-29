## Unreleased

* Allow `NativeActionSheet.show` to omit `cancelText`. The sheet now uses
  “Cancel” by default and has a popover anchor on iPad.
* Show a default “Confirm” action when both `NativeAlert` button titles are
  omitted. Supplying just one title still produces a single action.

## 0.0.1

* Initial release with 14 native iOS UI components:
  - NativeAlert, NativeActionSheet, NativeDatePicker, NativeShareSheet
  - NativeAppBar, NativeTabBar, NativeSearchBar, NativeSegmentedControl
  - NativeSwitch, NativePageControl, NativeProgressView, NativeActivityIndicator
  - NativeToolbar, NativeContextMenu
* 268+ SF Symbols support
* iOS 13.0+ support
