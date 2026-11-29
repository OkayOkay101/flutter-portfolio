import 'package:flutter_portfolio/app/registry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the portfolio has exactly its 23 pages', () {
    final ids = featureRegistry.map((e) => e.id).toList();
    expect(ids, hasLength(23));
    expect(
      ids,
      unorderedEquals([
        'bmr',
        'spam',
        'sorting',
        'queue',
        'puzzle',
        'guess',
        'tap',
        'bullethell',
        'flame',
        'tasks',
        'contacts',
        'inventory',
        'restTasks',
        'albums',
        'aiText',
        'mapDemo',
        'music',
        'basicsState',
        'basicsLayout',
        'basicsNavigation',
        'basicsForms',
        'basicsClock',
        'basicsHtml',
      ]),
    );
  });
}
