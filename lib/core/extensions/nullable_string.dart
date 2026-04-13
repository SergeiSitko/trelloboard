extension NullableStringX on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  /// Пустая или только пробелы после trim → `null`.
  String? get nullIfBlank {
    final s = this?.trim();
    if (s.isNullOrEmpty) {
      return null;
    }
    return s;
  }
}
