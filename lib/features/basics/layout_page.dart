import 'package:material_ui/material_ui.dart';

import '../../app/l10n_ext.dart';
import 'basics_widgets.dart';
import 'layout_logic.dart';

class LayoutPage extends StatelessWidget {
  const LayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BasicsTabsPage(
      title: l10n.basicsLayoutTitle,
      tabs: [
        (label: l10n.basicsLayoutTabScreen, child: const _ScreenSize()),
        (label: l10n.basicsLayoutTabOrientation, child: const _ByOrientation()),
        (label: l10n.basicsLayoutTabBreakpoints, child: const _Breakpoints()),
        (label: l10n.basicsLayoutTabOverflow, child: const _Overflowing()),
      ],
    );
  }
}

/// MediaQuery: the screen's size and orientation, and a box 80% as wide.
class _ScreenSize extends StatelessWidget {
  const _ScreenSize();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final size = MediaQuery.sizeOf(context);
    final orientation = MediaQuery.orientationOf(context);
    return ExerciseBody(
      children: [
        Text(
          l10n.basicsLayoutInfo(
            size.width.toStringAsFixed(2),
            size.height.toStringAsFixed(2),
            l10n.basicsLayoutOrientationName(orientation.name),
          ),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 24),
        Center(
          child: Container(
            key: const ValueKey('basicsLayout-wideBox'),
            width: size.width * 0.8,
            color: Colors.blue,
            padding: const EdgeInsets.all(16),
            child: Text(
              l10n.basicsLayoutWideBox,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ],
    );
  }
}

/// OrientationBuilder: upright, the boxes are wide and stacked; sideways, they
/// are tall and side by side.
class _ByOrientation extends StatelessWidget {
  const _ByOrientation();

  Widget _box(BuildContext context, int number, Size size) => Padding(
    padding: const EdgeInsets.all(10),
    child: Container(
      key: ValueKey('basicsLayout-turnBox-$number'),
      width: size.width,
      height: size.height,
      color: Colors.blueGrey,
      alignment: Alignment.center,
      child: Text(
        context.l10n.basicsLayoutNumber('n$number'),
        style: const TextStyle(color: Colors.white, fontSize: 18),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // It reads the shape of the space it is given, so it sits outside the
    // scroll view, which has no height limit.
    return OrientationBuilder(
      builder: (context, orientation) {
        final portrait = orientation == Orientation.portrait;
        final icon = Icon(
          portrait ? Icons.phone_android : Icons.tablet_android,
          size: 100,
          color: portrait ? Colors.blue : Colors.green,
        );
        final caption = Text(
          portrait ? l10n.basicsLayoutPortrait : l10n.basicsLayoutLandscape,
          style: const TextStyle(fontSize: 24),
        );
        return ExerciseBody(
          children: portrait
              ? [
                  Column(children: [icon, const SizedBox(height: 20), caption]),
                  for (var n = 1; n <= 3; n++)
                    Center(child: _box(context, n, const Size(300, 150))),
                ]
              : [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      icon,
                      const SizedBox(width: 20),
                      Flexible(child: caption),
                    ],
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (var n = 1; n <= 3; n++)
                          _box(context, n, const Size(150, 300)),
                      ],
                    ),
                  ),
                ],
        );
      },
    );
  }
}

/// LayoutBuilder: the number of columns follows the width available.
class _Breakpoints extends StatelessWidget {
  const _Breakpoints();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = columnsForWidth(constraints.maxWidth);
        return ExerciseBody(
          children: [
            Text(
              l10n.basicsLayoutColumns(
                '${constraints.maxWidth.round()}',
                '$columns',
              ),
              textAlign: TextAlign.center,
            ),
            for (final row in gridRows(columns))
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Row(
                  children: [
                    // Each box gets an equal share and is at most 100 wide.
                    for (final number in row)
                      Expanded(
                        child: Center(
                          child: Container(
                            key: ValueKey('basicsLayout-gridBox-$number'),
                            constraints: const BoxConstraints(maxWidth: 100),
                            height: 100,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.all(4),
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainerHighest,
                            alignment: Alignment.center,
                            child: FittedBox(
                              child: Text(
                                l10n.basicsLayoutNumber('n$number'),
                                style: const TextStyle(fontSize: 21),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

/// OverflowBar: big icons in a row, or stacked when the row would not fit.
class _Overflowing extends StatelessWidget {
  const _Overflowing();

  @override
  Widget build(BuildContext context) {
    return ExerciseBody(
      children: [
        Text(
          context.l10n.basicsLayoutOverflowHint,
          textAlign: TextAlign.center,
        ),
        const OverflowBar(
          alignment: MainAxisAlignment.center,
          overflowAlignment: OverflowBarAlignment.center,
          children: [
            Icon(Icons.star, size: 150),
            Icon(Icons.favorite, size: 150),
            Icon(Icons.face, size: 150),
            Icon(Icons.phone, size: 150),
            Icon(Icons.home, size: 150),
          ],
        ),
      ],
    );
  }
}
