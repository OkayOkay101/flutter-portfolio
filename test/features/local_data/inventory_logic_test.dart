import 'package:flutter_portfolio/features/local_data/inventory_logic.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('accepts whole numbers from 0 to the limit', () {
    expect(parseQuantity('0'), 0);
    expect(parseQuantity(' 12 '), 12);
    expect(parseQuantity('1000000'), 1000000);
  });

  test('rejects empty, non-numeric, negative, decimal and huge text', () {
    for (final bad in [
      '',
      '   ',
      'abc',
      '12a',
      '-1',
      '+3',
      '1.5',
      '1e3',
      '0x10',
      '1000001',
      '99999999999999999999999999',
    ]) {
      expect(parseQuantity(bad), isNull, reason: '"$bad"');
    }
  });
}
