class MethodName {
  static const String NATIVE_ALERT = "NATIVE_ALERT";

  static const String NATIVE_ACTION_SHEET = "NATIVE_ACTION_SHEET";

  static const String NATIVE_TAB_BAR = "NATIVE_TAB_BAR";

  static const String NATIVE_APP_BAR = "NATIVE_APP_BAR";

  static const String NATIVE_DATE_PICKER = "NATIVE_DATE_PICKER";

  static const String NATIVE_SHARE_SHEET = "NATIVE_SHARE_SHEET";

  static const String NATIVE_CONTEXT_MENU = "NATIVE_CONTEXT_MENU";

  static const String NATIVE_SEARCH_BAR = "NATIVE_SEARCH_BAR";

  static const String NATIVE_SEGMENTED_CONTROL = "NATIVE_SEGMENTED_CONTROL";

  static const String NATIVE_SWITCH = "NATIVE_SWITCH";

  static const String NATIVE_PAGE_CONTROL = "NATIVE_PAGE_CONTROL";

  static const String NATIVE_PROGRESS_VIEW = "NATIVE_PROGRESS_VIEW";

  static const String NATIVE_ACTIVITY_INDICATOR = "NATIVE_ACTIVITY_INDICATOR";

  static const String NATIVE_TOOLBAR = "NATIVE_TOOLBAR";
}

extension MethodNameExtension on String {
  String withId(int id) => "$this/$id";
}
