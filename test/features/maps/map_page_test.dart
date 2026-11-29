import 'package:flutter_portfolio/app/widgets.dart';
import 'package:flutter_portfolio/features/maps/map_page.dart';
import 'package:flutter_portfolio/features/maps/map_painter.dart';
import 'package:flutter_portfolio/features/maps/map_place_repository.dart';
import 'package:flutter_portfolio/features/maps/map_projection.dart';
import 'package:flutter_portfolio/features/maps/maps_features.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_feature.dart';
import '../../support/test_overrides.dart';

void main() {
  setUp(installTestOverrides);

  final canvas = find.byKey(const ValueKey('mapDemo-map'));

  Future<void> open(WidgetTester tester, [String code = 'en']) async {
    await pumpFeature(
      tester,
      mapFeatures.singleWhere((e) => e.id == 'mapDemo'),
      Locale(code),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapOn(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> press(WidgetTester tester, String text) =>
      tapOn(tester, find.text(text));

  Future<void> enter(WidgetTester tester, String field, String text) async {
    final finder = find.byKey(ValueKey('mapDemo-field-$field'));
    await tester.ensureVisible(finder);
    await tester.enterText(finder, text);
    await tester.pumpAndSettle();
  }

  String fieldText(WidgetTester tester, String field) => tester
      .widget<EditableText>(
        find.descendant(
          of: find.byKey(ValueKey('mapDemo-field-$field')),
          matching: find.byType(EditableText),
        ),
      )
      .controller
      .text;

  MapPainter painter(WidgetTester tester) =>
      tester
              .widget<CustomPaint>(find.byKey(const ValueKey('mapDemo-paint')))
              .painter!
          as MapPainter;

  /// Where [point] is on the screen right now.
  Offset screenOf(WidgetTester tester, GeoPoint point) {
    final rect = tester.getRect(canvas);
    return rect.topLeft +
        MapProjection(
          camera: painter(tester).camera,
          size: rect.size,
        ).toScreen(point);
  }

  Future<List<MapPlace>> places(WidgetTester tester) async {
    final future = mapPlaceRepository.all();
    await tester.pump(testRequestDelay);
    return future;
  }

  /// The button with [tooltip] in the list row titled [name].
  Finder rowButton(String name, String tooltip) => find.descendant(
    of: find.ancestor(of: find.text(name), matching: find.byType(ListTile)),
    matching: find.byTooltip(tooltip),
  );

  testWidgets('shows the banner, the drawn map and every place', (
    tester,
  ) async {
    await open(tester);
    expect(find.byType(MockDataBanner), findsOneWidget);
    expect(canvas, findsOneWidget);
    expect(painter(tester).places, hasLength(4));
    expect(painter(tester).camera, initialMapCamera);
    expect(painter(tester).currentLocation, mockCurrentLocation);
    expect(find.text('Sample Park'), findsOneWidget);
    expect(find.byType(Image), findsNothing);
  });

  testWidgets('every seed marker and the current location start in view', (
    tester,
  ) async {
    await open(tester);
    final rect = tester.getRect(canvas);
    for (final point in [
      mockCurrentLocation,
      ...painter(tester).places.map((p) => p.point),
    ]) {
      expect(rect.contains(screenOf(tester, point)), isTrue, reason: '$point');
    }
  });

  testWidgets('tapping an empty spot adds a place there', (tester) async {
    await open(tester);
    final rect = tester.getRect(canvas);
    final spot = rect.topLeft + const Offset(40, 30);
    final expected = MapProjection(
      camera: initialMapCamera,
      size: rect.size,
    ).toGeo(const Offset(40, 30));

    await tester.tapAt(spot);
    await tester.pumpAndSettle();
    expect(find.text('Save location'), findsOneWidget);
    expect(
      double.parse(fieldText(tester, 'latitude')),
      closeTo(expected.lat, 1e-5),
    );
    await press(tester, 'Save');
    expect(find.text('Please enter a name'), findsOneWidget);

    await enter(tester, 'name', '  Corner Cafe ');
    await press(tester, 'Save');

    final added = (await places(tester)).last;
    expect(added.name, 'Corner Cafe');
    expect(added.point.lat, closeTo(expected.lat, 1e-5));
    expect(added.point.lng, closeTo(expected.lng, 1e-5));
    expect(painter(tester).places, hasLength(5));
    expect(painter(tester).selectedId, added.id);
  });

  testWidgets('closing the form adds nothing', (tester) async {
    await open(tester);
    await tester.tapAt(tester.getRect(canvas).topLeft + const Offset(40, 30));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(180, 30));
    await tester.pumpAndSettle();
    expect(await places(tester), hasLength(4));
  });

  testWidgets('tapping a marker selects it instead of adding', (tester) async {
    await open(tester);
    final park = painter(tester).places.first;
    await tester.tapAt(screenOf(tester, park.point));
    await tester.pumpAndSettle();

    expect(find.text('Save location'), findsNothing);
    expect(painter(tester).selectedId, park.id);
    expect(
      find.text('Sample Park — Lat: 17.41850, Lng: 102.78150'),
      findsOneWidget,
    );
  });

  testWidgets('tapping a row moves the map to that place', (tester) async {
    await open(tester);
    await press(tester, 'Sample Market');
    final market = painter(tester).places[1];
    expect(painter(tester).camera.center, market.point);
    expect(painter(tester).camera.latSpan, lessThan(initialMapCamera.latSpan));
    expect(painter(tester).selectedId, market.id);
  });

  testWidgets('a place can be added by typing coordinates', (tester) async {
    await open(tester);
    await tapOn(tester, find.byTooltip('Add place'));
    await enter(tester, 'name', 'Typed Place');
    await enter(tester, 'latitude', '91');
    await enter(tester, 'longitude', 'abc');
    await press(tester, 'Save');
    expect(find.text('Enter a number from -90 to 90'), findsOneWidget);
    expect(find.text('Enter a number from -180 to 180'), findsOneWidget);

    await enter(tester, 'latitude', 'NaN');
    await enter(tester, 'longitude', '1e999');
    await press(tester, 'Save');
    expect(find.text('Enter a number from -90 to 90'), findsOneWidget);
    expect(find.text('Enter a number from -180 to 180'), findsOneWidget);

    await enter(tester, 'latitude', '-90');
    await enter(tester, 'longitude', '180');
    await press(tester, 'Save');
    expect(tester.takeException(), isNull);
    expect((await places(tester)).last.point, (lat: -90.0, lng: 180.0));
    // The camera followed it to the edge of the world.
    await tapOn(tester, find.byTooltip('Zoom out'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('editing keeps the old values and saves the new ones', (
    tester,
  ) async {
    await open(tester);
    await tapOn(tester, rowButton('Sample Park', 'Edit'));
    expect(find.text('Edit location'), findsOneWidget);
    expect(fieldText(tester, 'name'), 'Sample Park');
    expect(fieldText(tester, 'latitude'), '17.4185');

    await enter(tester, 'name', 'Big Park');
    await press(tester, 'Save');

    expect(find.text('Big Park'), findsOneWidget);
    expect(find.text('Sample Park'), findsNothing);
    final park = (await places(tester)).first;
    expect(park.name, 'Big Park');
    expect(park.point, (lat: 17.4185, lng: 102.7815));
  });

  testWidgets('delete asks first, then removes the marker', (tester) async {
    await open(tester);
    await tapOn(tester, rowButton('Sample Park', 'Delete'));
    await press(tester, 'Cancel');
    expect(painter(tester).places, hasLength(4));

    await tapOn(tester, rowButton('Sample Park', 'Delete'));
    await tapOn(tester, find.widgetWithText(FilledButton, 'Delete'));
    expect(painter(tester).places, hasLength(3));
    expect(find.text('Sample Park'), findsNothing);
  });

  testWidgets('deleting every place leaves an empty message', (tester) async {
    await open(tester);
    for (var i = 0; i < 4; i++) {
      await tapOn(tester, find.byTooltip('Delete').first);
      await tapOn(tester, find.widgetWithText(FilledButton, 'Delete'));
    }
    expect(find.text('No places yet.'), findsOneWidget);
    expect(canvas, findsOneWidget);
  });

  testWidgets('my location centres on the sample position', (tester) async {
    await open(tester);
    await press(tester, 'Sample Park');
    await tapOn(tester, find.byTooltip('My location (sample)'));
    expect(painter(tester).camera.center, mockCurrentLocation);
    expect(painter(tester).selectedId, isNull);
    expect(find.text('Sample location: 17.41050, 102.79050'), findsOneWidget);
  });

  testWidgets('zoom buttons and dragging move the camera', (tester) async {
    await open(tester);
    await tapOn(tester, find.byTooltip('Zoom in'));
    expect(painter(tester).camera.latSpan, initialMapCamera.latSpan / 2);
    await tapOn(tester, find.byTooltip('Zoom out'));
    expect(painter(tester).camera.latSpan, initialMapCamera.latSpan);

    await tester.drag(canvas, const Offset(80, 0));
    await tester.pumpAndSettle();
    expect(
      painter(tester).camera.center.lng,
      lessThan(initialMapCamera.center.lng),
    );
    expect(find.text('Save location'), findsNothing);
  });

  for (final code in ['en', 'th']) {
    testWidgets('the form fits above an open keyboard ($code)', (tester) async {
      await open(tester, code);
      await tester.tapAt(tester.getRect(canvas).topLeft + const Offset(40, 30));
      await tester.pumpAndSettle();
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      await tester.pumpAndSettle();
      await enter(tester, 'name', 'x' * 500);
      expect(tester.takeException(), isNull);
      expect(fieldText(tester, 'name').length, lessThanOrEqualTo(60));
    });
  }

  testWidgets('the page is translated', (tester) async {
    await open(tester, 'th');
    expect(find.byTooltip('ตำแหน่งของฉัน (ตัวอย่าง)'), findsOneWidget);
    expect(find.textContaining('แตะแผนที่เพื่อเพิ่มสถานที่'), findsOneWidget);
  });

  group('while a change is being saved', () {
    const slow = Duration(seconds: 2);

    setUp(() => mapPlaceRepository = InMemoryMapPlaceRepository(delay: slow));

    /// Long enough for a sheet or dialog to close, far shorter than [slow].
    Future<void> closeRoute(WidgetTester tester) async {
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
    }

    Future<void> tapAndWait(WidgetTester tester, Finder finder) async {
      await tester.tap(finder, warnIfMissed: false);
      await closeRoute(tester);
    }

    testWidgets('a progress bar shows and nothing else can be started', (
      tester,
    ) async {
      await open(tester);
      expect(find.byType(LinearProgressIndicator), findsNothing);
      await tapOn(tester, find.byTooltip('Add place'));
      await enter(tester, 'name', 'Once Only');
      await enter(tester, 'latitude', '17.41');
      await enter(tester, 'longitude', '102.79');
      await tapAndWait(tester, find.text('Save'));

      expect(find.byType(LinearProgressIndicator), findsOneWidget);
      expect(find.text('Updating places...'), findsOneWidget);

      await tapAndWait(tester, find.byTooltip('Add place'));
      expect(find.text('Save location'), findsNothing);
      await tester.tapAt(tester.getRect(canvas).topLeft + const Offset(40, 30));
      await closeRoute(tester);
      expect(find.text('Save location'), findsNothing);

      await tester.pumpAndSettle();
      expect(find.byType(LinearProgressIndicator), findsNothing);
      expect(find.text('Updating places...'), findsNothing);
      expect(painter(tester).places, hasLength(5));
      await tapOn(tester, find.byTooltip('Add place'));
      expect(find.text('Save location'), findsOneWidget);
    });

    testWidgets('the row being deleted cannot be edited', (tester) async {
      await open(tester);
      await tapOn(tester, rowButton('Sample Park', 'Delete'));
      await tapAndWait(tester, find.widgetWithText(FilledButton, 'Delete'));
      expect(find.byType(LinearProgressIndicator), findsOneWidget);

      await tapAndWait(tester, rowButton('Sample Park', 'Edit'));
      expect(find.text('Edit location'), findsNothing);

      await tester.pumpAndSettle();
      expect(find.text('Sample Park'), findsNothing);
      expect(find.byType(LinearProgressIndicator), findsNothing);
    });

    testWidgets('the bar is translated', (tester) async {
      await open(tester, 'th');
      await tapOn(tester, rowButton('Sample Park', 'ลบ'));
      await tapAndWait(tester, find.widgetWithText(FilledButton, 'ลบ'));
      expect(find.text('กำลังอัปเดตสถานที่...'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpAndSettle();
    });
  });

  testWidgets('leaving while loading or saving is safe', (tester) async {
    await pumpFeature(
      tester,
      mapFeatures.singleWhere((e) => e.id == 'mapDemo'),
      const Locale('en'),
    );
    await disposeFeature(tester);
    expect(tester.takeException(), isNull);

    await open(tester);
    await tapOn(tester, rowButton('Sample Park', 'Delete'));
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pump();
    await disposeFeature(tester);
    expect(tester.takeException(), isNull);
  });
}
