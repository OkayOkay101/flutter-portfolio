/// The only account the login exercise accepts. It protects nothing, and the
/// page shows it.
const String demoUsername = 'demo';
const String demoPassword = 'flutter-demo';

bool isDemoLogin(String username, String password) =>
    username == demoUsername && password == demoPassword;

/// The largest number the adding exercise accepts.
const int maxAddend = 1000000000;

/// [text] as a whole number from 0 to [maxAddend], or null.
int? parseAddend(String text) {
  final digits = text.trim();
  if (!RegExp(r'^[0-9]+$').hasMatch(digits)) return null;
  final value = int.tryParse(digits);
  return value == null || value > maxAddend ? null : value;
}

bool isEmail(String text) =>
    RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text.trim());

/// Digits, with optional spaces, dashes and plus signs: 6 to 15 digits.
bool isPhone(String text) {
  final trimmed = text.trim();
  if (!RegExp(r'^[0-9 +\-]+$').hasMatch(trimmed)) return false;
  final digits = RegExp('[0-9]').allMatches(trimmed).length;
  return digits >= 6 && digits <= 15;
}
