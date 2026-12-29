# Flutter Packages

This repository aggregates Flutter packages and plugins that I actively use,
maintain, or customize in my own projects.

Some of these projects are original implementations, while others are forks
that have been **significantly modified** to address limitations in upstream
designs or to support more advanced use cases such as:

- Custom native integrations
- System-level behaviors
- Enhanced APIs and extended configurations

The focus is not on experimental code, but on **usable, real-world Flutter
solutions** that can be confidently integrated into production applications.

Each project is maintained independently and linked here for easier discovery
and long-term maintenance.

## Working with the packages

This checkout combines local packages with Git submodules. To fetch the
versions pinned here and test a plugin from a fresh clone, run

```sh
git clone --recurse-submodules https://github.com/maojiu-bb/flutter_packages.git
cd flutter_packages/floating_window_android
flutter pub get
flutter analyze
flutter test
```

For an existing clone, run `git submodule update --init --recursive` from
the repository root before entering a package.

Report issues with a submodule in its own repository, such as
[biometric_authorization](https://github.com/maojiu-bb/biometric_authorization/issues)
or [floating_window_android](https://github.com/maojiu-bb/floating_window_android/issues).
For packages stored directly here, use the
[aggregate repository tracker](https://github.com/maojiu-bb/flutter_packages/issues).

## Packages

| Package | Description | Platform | Source |
| --- | --- | --- | --- |
| [awesome_notifications](./awesome_notifications) | A complete solution to create Local and Push Notifications, customizing buttons, images, sounds, emoticons and applying many different layouts | Android, iOS, Linux, macOS, Windows, Web | Fork |
| [biometric_authorization](./biometric_authorization) | A Flutter plugin for biometric authentication. Supports fingerprint, Face ID, Touch ID with both system and custom UI options | Android, iOS, macOS | Original |
| [caid_info_collection](./caid_info_collection) | iOS plugin exposing encrypted CAID information through a Flutter method channel | iOS | Original |
| [card_stack_swiper](./card_stack_swiper) | A highly customizable and smooth card stack swiper widget, supporting interactive gestures and programmatic control | All | Fork |
| [floating_window_android](./floating_window_android) | Draggable Flutter overlays with two-way messaging, engine prewarming and optional foreground service | Android | Original |
| [flutter_declarative_syntax](./flutter_declarative_syntax) | A Flutter plugin that provides declarative syntax extensions for common widget modifications, making Flutter code more readable and maintainable | All | Original |
| [flutter_native_alert_kit](./flutter_native_alert_kit) | A Flutter plugin for displaying native iOS alerts and action sheets with fully customizable parameters | iOS | Original |
| [flutter_native_ui_kit](./flutter_native_ui_kit) | A Flutter plugin for creating native UI components with customizable parameters | iOS | Original |
| [flutter_permission_kit](./flutter_permission_kit) | A comprehensive Flutter plugin for managing iOS system permissions with customizable UI and unified API for camera, photos, microphone, location, contacts, notifications, and more | iOS | Original |
| [flutter_workmanager](./flutter_workmanager) | Flutter Workmanager. This plugin allows you to schedule background work on Android and iOS | Android, iOS | Fork |
| [media_carousel_wrapper](./media_carousel_wrapper) | A Flutter package for creating media carousels that support both images and videos with smooth animations, caching, and customizable indicators | All | Original |
| [mj_video_player](./mj_video_player) | A powerful and customizable video player for Flutter with enhanced controls and features | All | Original |
| [notification_with_pool](./notification_with_pool) | A Flutter plugin for managing local notifications with content pool support. Create, schedule, and manage notifications efficiently with random content selection | iOS | Original |
| [tencent_cos](./tencent_cos) | A Flutter package for Tencent Cloud Object Storage (COS) with easy-to-use upload, download, and delete functionality | Android, iOS | Original |
| [tiktok_app_events_ios](./tiktok_app_events_ios) | A Flutter plugin for integrating TikTok's App Events SDK to track and report user events to TikTok's advertising platform | iOS | Original |
| [waveform](./waveform) | Build highly customizable & beautiful animated waveforms in your Flutter app | All | Fork |
