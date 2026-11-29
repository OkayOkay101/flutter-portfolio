import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

const String savedInputsKey = 'basicsForms.savedItems';

/// The saved texts, oldest first. Data that cannot be read counts as none.
Future<List<String>> loadSavedInputs() async {
  final prefs = await SharedPreferences.getInstance();
  final stored = prefs.get(savedInputsKey);
  if (stored is! String) return [];
  try {
    final decoded = jsonDecode(stored);
    if (decoded is List && decoded.every((item) => item is String)) {
      return decoded.cast<String>().toList();
    }
  } on FormatException {
    // Fall through to the empty list.
  }
  return [];
}

/// Replaces the saved texts. Throws if the device refuses to store them.
Future<void> storeSavedInputs(List<String> items) async {
  final prefs = await SharedPreferences.getInstance();
  if (!await prefs.setString(savedInputsKey, jsonEncode(items))) {
    throw Exception('the saved texts could not be written');
  }
}
