class Validators {
  static bool isNotBlank(String? value) =>
      value != null && value.trim().isNotEmpty;

  static String trimOrEmpty(String? value) => value?.trim() ?? '';
}
