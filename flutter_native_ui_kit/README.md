# flutter_native_ui_kit

A Flutter plugin that provides native iOS UI components, delivering the authentic iOS look and feel that Flutter's Material and Cupertino widgets can't fully replicate.

## Features

- **14 native iOS UI components** — 4 existing + 10 new
- **Two integration patterns** — method channel for modals, platform views for embedded UI
- **268+ SF Symbols** — type-safe access to Apple's icon system
- **iOS 13.0+** minimum deployment target

## Components

### Modal / Imperative (Method Channel)

| Component | Description |
|---|---|
| `NativeAlert` | Native `UIAlertController` with confirm/cancel actions |
| `NativeActionSheet` | Native action sheet with multiple options |
| `NativeDatePicker` | Date/time picker with iOS wheel-style UI |
| `NativeShareSheet` | Native `UIActivityViewController` share dialog |

### Embedded (Platform View)

| Component | Description |
|---|---|
| `NativeAppBar` | `UINavigationBar` with title, leading button, and action buttons |
| `NativeTabBar` | `UITabBarController` with icons and active/inactive colors |
| `NativeSearchBar` | `UISearchBar` with text change, submit, and cancel events |
| `NativeSegmentedControl` | `UISegmentedControl` with selection callback |
| `NativeSwitch` | `UISwitch` toggle with value change callback |
| `NativePageControl` | `UIPageControl` dot indicator with page change callback |
| `NativeProgressView` | `UIProgressView` linear progress bar |
| `NativeActivityIndicator` | `UIActivityIndicatorView` loading spinner |
| `NativeToolbar` | `UIToolbar` with configurable button items |
| `NativeContextMenu` | Long-press context menu on wrapped content |

## Installation

To use version 0.0.2 directly from GitHub, add the following dependency and run `flutter pub get`.

```yaml
dependencies:
  flutter_native_ui_kit:
    git:
      url: https://github.com/maojiu-bb/flutter_packages.git
      ref: main
      path: flutter_native_ui_kit
```

## Usage

### NativeAlert

Omit both button titles to show a single “Confirm” action. Pass only
`cancelText` for a single cancel action that returns `AlertResult.cancel`.

```dart
NativeAlert.show(
  title: "Delete Item",
  message: "This action cannot be undone.",
  cancelText: "Cancel",
  confirmText: "Delete",
  isDestructive: true,
  onResult: (AlertResult result) {
    if (result == AlertResult.confirm) {
      // confirmed
    }
  },
);
```

### NativeActionSheet

`cancelText` defaults to “Cancel”. The callback receives the selected cell
or `null` on cancellation, including a tap outside the popover on iPad.

```dart
NativeActionSheet.show(
  title: "Choose an option",
  cancelText: "Cancel",
  cells: [
    ActionSheetCell(label: "Edit", key: "edit"),
    ActionSheetCell(label: "Delete", key: "delete", isDestructive: true),
  ],
  onResult: (ActionSheetCell? cell) {
    print("Selected: ${cell?.key}");
  },
);
```

### NativeDatePicker

```dart
NativeDatePicker.show(
  mode: DatePickerMode.date,
  initialDate: DateTime.now(),
  minimumDate: DateTime(2020),
  maximumDate: DateTime(2030),
  title: "Select Date",
  onConfirm: (DateTime date) {
    print("Selected: $date");
  },
  onCancel: () {
    print("Cancelled");
  },
);
```

### NativeShareSheet

```dart
NativeShareSheet.show(
  text: "Check this out!",
  subject: "Shared Content",
  urls: ["https://example.com"],
  onResult: (bool completed) {
    print("Shared: $completed");
  },
);
```

### NativeAppBar

```dart
NativeAppBar(
  title: "Detail",
  titleColor: Colors.white,
  leading: SfSymbol(symbol: SfSymbolData.chevronLeft, color: Colors.white),
  actions: [
    SfSymbol(symbol: SfSymbolData.heart, color: Colors.red),
    SfSymbol(symbol: SfSymbolData.ellipsis, color: Colors.white),
  ],
  onLeadingPressed: () => Navigator.pop(context),
  onActionPressed: (index) => print("Action $index tapped"),
);
```

### NativeTabBar

```dart
NativeTabBar(
  activeColor: Colors.pink,
  items: [
    NativeTabBarItem(label: "Home", symbol: SfSymbol(symbol: SfSymbolData.house)),
    NativeTabBarItem(label: "Settings", symbol: SfSymbol(symbol: SfSymbolData.gearshape)),
  ],
  onTabSelected: (index) {
    setState(() => _currentIndex = index);
  },
);
```

### NativeSearchBar

```dart
NativeSearchBar(
  placeholder: "Search...",
  showsCancelButton: true,
  onTextChanged: (text) => print("Changed: $text"),
  onSearchSubmitted: (text) => print("Submitted: $text"),
  onCancelButtonTapped: () => print("Cancelled"),
);
```

### NativeSegmentedControl

```dart
NativeSegmentedControl(
  segments: ["All", "Favorites", "Recent"],
  selectedIndex: 0,
  selectedTintColor: Colors.blue,
  onValueChanged: (index) => print("Selected: $index"),
);
```

### NativeSwitch

```dart
NativeSwitch(
  value: true,
  activeColor: Colors.green,
  onChanged: (value) => print("Toggled: $value"),
);
```

### NativePageControl

```dart
NativePageControl(
  numberOfPages: 5,
  currentPage: 0,
  currentPageIndicatorTintColor: Colors.white,
  pageIndicatorTintColor: Colors.grey,
  hidesForSinglePage: true,
  onPageChanged: (page) => print("Page: $page"),
);
```

### NativeProgressView

```dart
NativeProgressView(
  progress: 0.65,
  progressTintColor: Colors.blue,
  trackTintColor: Colors.grey.shade300,
);
```

### NativeActivityIndicator

```dart
NativeActivityIndicator(
  animating: true,
  color: Colors.white,
  style: ActivityIndicatorStyle.large,
);
```

### NativeToolbar

```dart
NativeToolbar(
  items: [
    NativeToolbarItem(symbol: SfSymbol(symbol: SfSymbolData.plus)),
    NativeToolbarItem(label: "Action"),
    NativeToolbarItem(symbol: SfSymbol(symbol: SfSymbolData.trash), isDestructive: true),
  ],
  onItemPressed: (index) => print("Item $index pressed"),
);
```

### NativeContextMenu

```dart
SizedBox(
  width: 200,
  height: 200,
  child: NativeContextMenu(
    items: [
      ContextMenuItem(label: "Copy", key: "copy", symbol: SfSymbol(symbol: SfSymbolData.docOnDoc)),
      ContextMenuItem(label: "Delete", key: "delete", symbol: SfSymbol(symbol: SfSymbolData.trash), isDestructive: true),
    ],
    onItemSelected: (key) => print("Selected: $key"),
  ),
);
```

## SF Symbols

The package includes 268+ SF Symbols for use with native components:

```dart
final icon = SfSymbol(
  symbol: SfSymbolData.heart,
  color: Colors.red,
);
```

Common symbols: `house`, `gearshape`, `heart`, `star`, `magnifyingGlass`, `plus`, `trash`, `chevronLeft`, `ellipsis`, `person`, `bell`, `envelope`, `bookmark`, `share`, `docOnDoc`.

See `lib/common/sf_symbol_data.dart` for the full list.

## Requirements

- iOS 13.0+
- Flutter 3.3.0+
- Dart 3.5.0+

## License

MIT
