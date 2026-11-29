import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'map_projection.dart';

typedef MapPlaceInput = ({String name, GeoPoint point});

/// Asks for a name and coordinates in a bottom sheet. Returns null if it was
/// closed without saving.
Future<MapPlaceInput?> showMapPlaceForm(
  BuildContext context, {
  required String heading,
  String name = '',
  GeoPoint? point,
}) {
  return showModalBottomSheet<MapPlaceInput>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _MapPlaceForm(heading: heading, name: name, point: point),
  );
}

class _MapPlaceForm extends StatefulWidget {
  const _MapPlaceForm({required this.heading, required this.name, this.point});

  final String heading;
  final String name;
  final GeoPoint? point;

  @override
  State<_MapPlaceForm> createState() => _MapPlaceFormState();
}

class _MapPlaceFormState extends State<_MapPlaceForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.name);
  late final _latitude = TextEditingController(
    text: widget.point?.lat.toString(),
  );
  late final _longitude = TextEditingController(
    text: widget.point?.lng.toString(),
  );

  @override
  void dispose() {
    _name.dispose();
    _latitude.dispose();
    _longitude.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    Navigator.of(context).pop((
      name: _name.text.trim(),
      point: (
        lat: parseCoordinate(_latitude.text, 90)!,
        lng: parseCoordinate(_longitude.text, 180)!,
      ),
    ));
  }

  Widget _coordinate(
    String name,
    TextEditingController controller,
    String label,
    int limit,
  ) {
    return TextFormField(
      key: ValueKey('mapDemo-field-$name'),
      controller: controller,
      maxLength: 24,
      keyboardType: const TextInputType.numberWithOptions(
        signed: true,
        decimal: true,
      ),
      textInputAction: TextInputAction.next,
      validator: (value) =>
          parseCoordinate(value ?? '', limit.toDouble()) == null
          ? context.l10n.mapDemoNumberRange(-limit, limit)
          : null,
      decoration: InputDecoration(
        labelText: label,
        errorMaxLines: 3,
        counterText: '',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      // Not a lazy list: every field must exist so that it is validated.
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.heading,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('mapDemo-field-name'),
                controller: _name,
                maxLength: 60,
                textInputAction: TextInputAction.next,
                validator: (value) => (value ?? '').trim().isEmpty
                    ? l10n.mapDemoNameRequired
                    : null,
                decoration: InputDecoration(labelText: l10n.mapDemoName),
              ),
              const SizedBox(height: 8),
              _coordinate('latitude', _latitude, l10n.mapDemoLatitude, 90),
              const SizedBox(height: 12),
              _coordinate('longitude', _longitude, l10n.mapDemoLongitude, 180),
              const SizedBox(height: 16),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FilledButton(
                  onPressed: _submit,
                  child: Text(l10n.commonSave),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
