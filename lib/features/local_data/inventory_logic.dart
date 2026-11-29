/// Largest quantity the form accepts.
const int quantityLimit = 1000000;

final _digits = RegExp(r'^[0-9]+$');

/// A whole number from 0 to [quantityLimit], or null for anything else.
int? parseQuantity(String text) {
  final trimmed = text.trim();
  if (!_digits.hasMatch(trimmed)) return null;
  final value = int.tryParse(trimmed);
  return value == null || value > quantityLimit ? null : value;
}
