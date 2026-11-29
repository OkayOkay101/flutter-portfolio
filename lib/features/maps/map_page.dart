import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import '../../app/widgets.dart';
import 'map_painter.dart';
import 'map_place_form.dart';
import 'map_place_repository.dart';
import 'map_projection.dart';

const MapCamera initialMapCamera = (
  center: (lat: 17.4120, lng: 102.7900),
  latSpan: 0.03,
);

/// How close the camera goes when a place is picked from the list.
const double _focusLatSpan = 0.01;

class MapDemoPage extends StatefulWidget {
  const MapDemoPage({super.key});

  @override
  State<MapDemoPage> createState() => _MapDemoPageState();
}

typedef _MapData = ({List<MapPlace> places, GeoPoint currentLocation});

class _MapDemoPageState extends State<MapDemoPage> {
  final MapPlaceRepository _repository = mapPlaceRepository;
  _MapData? _data;
  bool _failed = false;

  /// True while a change is being saved and the places are read again.
  bool _busy = false;
  MapCamera _camera = initialMapCamera;
  int? _selectedId;
  bool _showingCurrent = false;

  @override
  void initState() {
    super.initState();
    _run();
  }

  /// Runs [write], if given, then reads everything again.
  Future<void> _run([Future<void> Function()? write]) async {
    // The first read has its own spinner. Later ones leave the old places on
    // screen, which must not be used until the new ones are here.
    if (_data != null) setState(() => _busy = true);
    try {
      await write?.call();
      final data = (
        places: await _repository.all(),
        currentLocation: await _repository.currentLocation(),
      );
      if (mounted) {
        setState(() {
          _data = data;
          _failed = false;
        });
      }
    } on Exception catch (error) {
      debugPrint('Map data error: $error');
      if (mounted) setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _retry() {
    setState(() {
      _failed = false;
      _data = null;
    });
    _run();
  }

  Future<void> _add([GeoPoint? point]) async {
    final input = await showMapPlaceForm(
      context,
      heading: context.l10n.mapDemoNewPlace,
      point: point,
    );
    if (input == null || !mounted) return;
    await _run(() async {
      final id = await _repository.add(input.name, input.point);
      _selectedId = id;
      _showingCurrent = false;
    });
  }

  Future<void> _edit(MapPlace place) async {
    final input = await showMapPlaceForm(
      context,
      heading: context.l10n.mapDemoEditPlace,
      name: place.name,
      point: place.point,
    );
    if (input == null || !mounted) return;
    await _run(() => _repository.update(place.id, input.name, input.point));
  }

  Future<void> _delete(MapPlace place) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final l10n = dialogContext.l10n;
        return AlertDialog(
          scrollable: true,
          title: Text(l10n.mapDemoDeleteTitle),
          content: Text(l10n.mapDemoDeleteMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.commonDelete),
            ),
          ],
        );
      },
    );
    if (!(confirmed ?? false) || !mounted) return;
    await _run(() async {
      await _repository.delete(place.id);
      if (_selectedId == place.id) _selectedId = null;
    });
  }

  void _select(MapPlace place) => setState(() {
    _selectedId = place.id;
    _showingCurrent = false;
  });

  void _focus(MapPlace place) {
    _select(place);
    setState(
      () => _camera = (
        center: place.point,
        latSpan: math.min(_camera.latSpan, _focusLatSpan),
      ),
    );
  }

  void _goToCurrentLocation(GeoPoint location) => setState(() {
    _camera = (center: location, latSpan: _camera.latSpan);
    _selectedId = null;
    _showingCurrent = true;
  });

  void _zoom(double factor) =>
      setState(() => _camera = zoomCamera(_camera, factor));

  void _onTap(_MapData data, Offset at, Size size) {
    final projection = MapProjection(camera: _camera, size: size);
    final index = markerAt(projection, [
      for (final place in data.places) place.point,
    ], at);
    if (index != null) {
      _select(data.places[index]);
      return;
    }
    final geo = clampGeo(projection.toGeo(at));
    // Six decimals are about ten centimetres.
    double rounded(double value) => double.parse(value.toStringAsFixed(6));
    _add((lat: rounded(geo.lat), lng: rounded(geo.lng)));
  }

  String _coordinates(GeoPoint point) => context.l10n.mapDemoCoordinates(
    point.lat.toStringAsFixed(5),
    point.lng.toStringAsFixed(5),
  );

  String _info(_MapData data) {
    final l10n = context.l10n;
    for (final place in data.places) {
      if (place.id == _selectedId) {
        return l10n.mapDemoSelected(place.name, _coordinates(place.point));
      }
    }
    if (_showingCurrent) {
      return l10n.mapDemoCurrentLocation(
        data.currentLocation.lat.toStringAsFixed(5),
        data.currentLocation.lng.toStringAsFixed(5),
      );
    }
    return l10n.mapDemoHint;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final data = _data;
    return Scaffold(
      // The only text fields are in a sheet, which makes its own room for the
      // keyboard. The map behind it keeps its size.
      resizeToAvoidBottomInset: false,
      appBar: AppBar(title: Text(l10n.mapDemoTitle)),
      body: Column(
        children: [
          const MockDataBanner(),
          Expanded(
            child: _failed
                ? ErrorRetry(message: l10n.mapDemoError, onRetry: _retry)
                : data == null
                ? const Center(child: CircularProgressIndicator())
                : Stack(
                    fit: StackFit.expand,
                    children: [
                      AbsorbPointer(absorbing: _busy, child: _content(data)),
                      if (_busy) _busyBar(),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  /// Lies over the top of the map, so that nothing below it moves.
  Widget _busyBar() {
    return Align(
      alignment: Alignment.topCenter,
      child: Material(
        color: Theme.of(context).colorScheme.secondaryContainer,
        child: Semantics(
          liveRegion: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const LinearProgressIndicator(),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  context.l10n.mapDemoBusy,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _content(_MapData data) {
    final l10n = context.l10n;
    return Column(
      children: [
        Expanded(flex: 2, child: _map(data)),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.add_location_alt),
              tooltip: l10n.mapDemoAddPlace,
              onPressed: _add,
            ),
            IconButton(
              icon: const Icon(Icons.my_location),
              tooltip: l10n.mapDemoMyLocation,
              onPressed: () => _goToCurrentLocation(data.currentLocation),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.zoom_out),
              tooltip: l10n.mapDemoZoomOut,
              onPressed: () => _zoom(2),
            ),
            IconButton(
              icon: const Icon(Icons.zoom_in),
              tooltip: l10n.mapDemoZoomIn,
              onPressed: () => _zoom(0.5),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            width: double.infinity,
            child: Text(
              _info(data),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        const Divider(),
        Expanded(flex: 3, child: _list(data)),
      ],
    );
  }

  Widget _map(_MapData data) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        return Semantics(
          label: context.l10n.mapDemoMapLabel,
          child: GestureDetector(
            key: const ValueKey('mapDemo-map'),
            behavior: HitTestBehavior.opaque,
            onTapUp: (details) => _onTap(data, details.localPosition, size),
            onPanUpdate: (details) => setState(
              () => _camera = panCamera(_camera, details.delta, size),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRect(
                  child: CustomPaint(
                    key: const ValueKey('mapDemo-paint'),
                    painter: MapPainter(
                      camera: _camera,
                      places: data.places,
                      currentLocation: data.currentLocation,
                      selectedId: _selectedId,
                      colors: theme.colorScheme,
                      textDirection: Directionality.of(context),
                      labelStyle: theme.textTheme.labelSmall!,
                    ),
                  ),
                ),
                PositionedDirectional(
                  start: 6,
                  // The top corner stays clear of the sample markers.
                  top: 4,
                  child: IgnorePointer(
                    child: Text(
                      context.l10n.mapDemoNotToScale,
                      style: theme.textTheme.labelSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _list(_MapData data) {
    if (data.places.isEmpty) {
      return Center(child: Text(context.l10n.mapDemoEmpty));
    }
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: data.places.length,
      itemBuilder: (_, index) {
        final place = data.places[index];
        return ListTile(
          contentPadding: const EdgeInsetsDirectional.only(start: 16, end: 4),
          selected: place.id == _selectedId,
          title: Text(place.name),
          subtitle: Text(_coordinates(place.point)),
          onTap: () => _focus(place),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.edit),
                tooltip: context.l10n.commonEdit,
                onPressed: () => _edit(place),
              ),
              IconButton(
                icon: const Icon(Icons.delete),
                tooltip: context.l10n.commonDelete,
                onPressed: () => _delete(place),
              ),
            ],
          ),
        );
      },
    );
  }
}
