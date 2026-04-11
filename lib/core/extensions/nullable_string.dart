extension NullableStringX on String? {
  /// Пустая или только пробелы после trim → `null`.
  String? get nullIfBlank {
    final s = this?.trim();
    if (s == null || s.isEmpty) {
      return null;
    }
    return s;
  }
}
