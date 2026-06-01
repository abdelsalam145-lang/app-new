String? orderDetailsDisplayElevatorType(String? rawValue) {
  final value = rawValue?.trim() ?? '';
  if (value.isEmpty) return null;

  if (_numericPlaceholderPattern.hasMatch(value)) {
    return null;
  }

  final normalized = value.toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  if (_englishCategoryIdPlaceholderPattern.hasMatch(normalized) ||
      _arabicCategoryIdPlaceholderPattern.hasMatch(value)) {
    return null;
  }

  return value;
}

final RegExp _numericPlaceholderPattern = RegExp(r'^[#\s\-0-9\u0660-\u0669]+$');

final RegExp _englishCategoryIdPlaceholderPattern = RegExp(
  r'^category\s+id\s*#?\s*[0-9\u0660-\u0669]+$',
);

final RegExp _arabicCategoryIdPlaceholderPattern = RegExp(
  r'^التصنيف\s*#?\s*[0-9\u0660-\u0669]+$',
);
