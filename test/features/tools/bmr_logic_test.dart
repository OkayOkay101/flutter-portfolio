import 'package:flutter_portfolio/features/tools/bmr_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('harrisBenedictBmr', () {
    test('male 70 kg, 175 cm, 25 y', () {
      expect(
        harrisBenedictBmr(male: true, weightKg: 70, heightCm: 175, age: 25),
        closeTo(1730.0, 1e-9),
      );
    });

    test('female 60 kg, 165 cm, 30 y uses the constant 655', () {
      expect(
        harrisBenedictBmr(male: false, weightKg: 60, heightCm: 165, age: 30),
        closeTo(1387.0, 1e-9),
      );
    });
  });

  test('activity factors keep the original five values in order', () {
    expect(ActivityLevel.values.map((a) => a.factor), [
      1.2,
      1.375,
      1.55,
      1.7,
      1.9,
    ]);
  });

  group('calculateBmr', () {
    BmrResult? calculate({
      String age = '25',
      String weight = '70',
      String height = '175',
      bool male = true,
      ActivityLevel activity = ActivityLevel.none,
    }) => calculateBmr(
      male: male,
      age: age,
      weight: weight,
      height: height,
      activity: activity,
    );

    test('TDEE is BMR times the activity factor', () {
      final result = calculate(activity: ActivityLevel.moderate)!;
      expect(result.bmr, closeTo(1730.0, 1e-9));
      expect(result.tdee, closeTo(1730.0 * 1.55, 1e-9));
    });

    test('accepts decimals and surrounding spaces', () {
      expect(calculate(weight: ' 70.5 ', height: '175.0'), isNotNull);
    });

    test('accepts the limits of each range', () {
      expect(calculate(age: '1', weight: '500', height: '300'), isNotNull);
      expect(calculate(age: '120', weight: '500', height: '300'), isNotNull);
    });

    test('rejects empty, non-numeric and non-finite input', () {
      for (final bad in ['', '  ', 'abc', '1,5', 'NaN', 'Infinity']) {
        expect(calculate(age: bad), isNull, reason: 'age "$bad"');
        expect(calculate(weight: bad), isNull, reason: 'weight "$bad"');
        expect(calculate(height: bad), isNull, reason: 'height "$bad"');
      }
      expect(calculate(age: '25.5'), isNull);
    });

    test('rejects zero, negative and out-of-range input', () {
      for (final bad in ['0', '-5', '1e300', '99999999999999999999']) {
        expect(calculate(age: bad), isNull, reason: 'age "$bad"');
        expect(calculate(weight: bad), isNull, reason: 'weight "$bad"');
        expect(calculate(height: bad), isNull, reason: 'height "$bad"');
      }
      expect(calculate(age: '121'), isNull);
      expect(calculate(weight: '500.1'), isNull);
      expect(calculate(height: '300.1'), isNull);
    });

    test('rejects a combination that gives a BMR of zero or less', () {
      expect(calculate(age: '120', weight: '1', height: '30'), isNull);
    });
  });
}
