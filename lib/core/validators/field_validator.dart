import 'package:flutter/services.dart';

/// Returns a composed validator that runs each rule in order,
/// returning the first error message or null if all pass.
typedef Validator = String? Function(String?);

abstract final class FieldValidator {
  // ── Primitive rules ───────────────────────────────────────────────────────

  static Validator required({required String message}) =>
      (value) => (value == null || value.trim().isEmpty) ? message : null;

  static Validator minLength(int min, {required String message}) =>
      (value) => value != null && value.trim().length < min ? message : null;

  static Validator maxLength(int max, {required String message}) =>
      (value) => value != null && value.trim().length > max ? message : null;

  static Validator pattern(RegExp regex, {required String message}) =>
      (value) =>
          value != null &&
              value.trim().isNotEmpty &&
              !regex.hasMatch(value.trim())
          ? message
          : null;

  static Validator minWords(int min, {required String message}) => (value) {
    if (value == null) return null;
    final wordCount = value
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .length;
    return wordCount < min ? message : null;
  };

  // ── Composer ─────────────────────────────────────────────────────────────

  /// Runs [validators] in order, returning the first error or null.
  static Validator compose(List<Validator> validators) => (value) {
    for (final v in validators) {
      final error = v(value);
      if (error != null) return error;
    }
    return null;
  };

  // ── Pre-built validators ─────────────────────────────────────────────────

  /// Accepts Arabic letters, English letters, and spaces only.
  static final RegExp _namePattern = RegExp(r'^[؀-ۿݐ-ݿA-Za-z\s]+$');

  /// Blocks any character that is not an Arabic letter, English letter, or space.
  static final TextInputFormatter nameFormatter =
      FilteringTextInputFormatter.allow(RegExp(r'[؀-ۿݐ-ݿA-Za-z\s]'));

  static Validator fullName({
    required String requiredMessage,
    required String tooShortMessage,
    required String tooLongMessage,
    required String invalidMessage,
    required String twoWordsMessage,
  }) => compose([
    required(message: requiredMessage),
    minLength(2, message: tooShortMessage),
    maxLength(50, message: tooLongMessage),
    pattern(_namePattern, message: invalidMessage),
    minWords(2, message: twoWordsMessage),
  ]);
}
