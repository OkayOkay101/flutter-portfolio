/// How active a person is. TDEE is BMR times [factor].
enum ActivityLevel {
  none(1.2),
  light(1.375),
  moderate(1.55),
  heavy(1.7),
  athlete(1.9);

  const ActivityLevel(this.factor);
  final double factor;
}

class BmrResult {
  const BmrResult({required this.bmr, required this.tdee});
  final double bmr;
  final double tdee;
}

/// Harris-Benedict BMR in kcal per day, with the rounded coefficients of the
/// original coursework.
double harrisBenedictBmr({
  required bool male,
  required double weightKg,
  required double heightCm,
  required int age,
}) => male
    ? 66 + 13.7 * weightKg + 5 * heightCm - 6.8 * age
    : 655 + 9.6 * weightKg + 1.8 * heightCm - 4.7 * age;

/// Calculates from the raw form text. Returns null when a field is not a number
/// in a plausible human range, or the formula gives no positive result.
BmrResult? calculateBmr({
  required bool male,
  required String age,
  required String weight,
  required String height,
  required ActivityLevel activity,
}) {
  final years = int.tryParse(age.trim());
  final weightKg = _parseInRange(weight, 1, 500);
  final heightCm = _parseInRange(height, 30, 300);
  if (years == null || years < 1 || years > 120) return null;
  if (weightKg == null || heightCm == null) return null;

  final bmr = harrisBenedictBmr(
    male: male,
    weightKg: weightKg,
    heightCm: heightCm,
    age: years,
  );
  if (bmr <= 0) return null;
  return BmrResult(bmr: bmr, tdee: bmr * activity.factor);
}

double? _parseInRange(String text, double min, double max) {
  final value = double.tryParse(text.trim());
  // NaN fails both comparisons, so test for the valid range, not outside it.
  return value != null && value >= min && value <= max ? value : null;
}
