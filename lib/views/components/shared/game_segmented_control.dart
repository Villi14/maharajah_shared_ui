import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/rendering.dart';

import '../../../model/app_constants.dart';
import 'app_theme_of.dart';
import 'game_style.dart';

/// The game look's tabs (owner, 2026-10-20: "tabs raised instead of dark
/// outlines"): the chosen segment is a raised [GameFace] sliding along the
/// well, the others lie flat in it.
///
/// A drop-in for [CupertinoSlidingSegmentedControl] with its exact geometry -
/// padding 3 x 2, equal segments, 1 px separators inset 5, height at least 28,
/// the thumb 1 px wider than its segment on each side, 13 px labels in w500
/// (w600 when chosen) and every segment as wide as its boldest label - so a
/// screen keeps every size and position it had. Tap to choose; the thumb
/// slides, it is not dragged.
class GameSegmentedControl<T extends Object> extends StatelessWidget {
  const GameSegmentedControl({
    super.key,
    required this.children,
    required this.groupValue,
    required this.onValueChanged,
    this.padding = const EdgeInsets.symmetric(vertical: 2, horizontal: 3),
  });

  final Map<T, Widget> children;
  final T? groupValue;
  final ValueChanged<T?> onValueChanged;
  final EdgeInsetsGeometry padding;

  static const double _minHeight = 28;
  static const double _separatorWidth = 1;
  static const double _thumbInset = 1;
  static const Duration _slide = Duration(milliseconds: 260);
  static const Color _separatorColor = Color(0x4D8E8E93);
  static const Color _white = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    final palette = GamePalette.of(appThemeOf(context));
    final keys = children.keys.toList(growable: false);
    final count = keys.length;
    final selected = groupValue == null ? -1 : keys.indexOf(groupValue!);
    // Lettered like every game face: white, or dark where white would not
    // read (the raised tab on a light theme).
    final thumbFace = palette.tab;
    final base = DefaultTextStyle.of(context).style;
    final wellLabel = GamePalette.labelOn(palette.well, light: _white);
    final thumbLabel = GamePalette.labelOn(thumbFace, light: _white);

    final row = <Widget>[];
    for (var i = 0; i < count; i++) {
      if (i > 0) {
        final hidden = selected == i || selected == i - 1;
        row.add(
          Padding(
            key: ValueKey<int>(i),
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: AnimatedOpacity(
              opacity: hidden ? 0 : 1,
              duration: const Duration(milliseconds: 200),
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  color: _separatorColor,
                  borderRadius: BorderRadius.all(
                    Radius.circular(_separatorWidth / 2),
                  ),
                ),
                child: SizedBox(width: _separatorWidth),
              ),
            ),
          ),
        );
      }
      final value = keys[i];
      // One line, shrunk only when it does not fit. The segment stays as tall
      // as a one-line label (`_LabelHeight`), so a label left to wrap lost its
      // second line: German "Kurze Rochade" read "Kurze", Russian "Интерфейс"
      // read "Интерфей" on a 360 dp phone (emulator sweep, 2026-11-14).
      final child = FittedBox(fit: BoxFit.scaleDown, child: children[value]!);
      row.add(
        Expanded(
          child: Semantics(
            button: true,
            selected: i == selected,
            inMutuallyExclusiveGroup: true,
            onTap: () => onValueChanged(value),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onValueChanged(value),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                // Sized by the bold label, like the Cupertino segment, so the
                // label does not shift as the weight changes.
                child: IndexedStack(
                  key: ValueKey<T>(value),
                  alignment: Alignment.center,
                  children: [
                    AnimatedDefaultTextStyle(
                      style: base.merge(
                        TextStyle(
                          color: i == selected ? thumbLabel : wellLabel,
                          fontWeight: i == selected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          fontSize: 13,
                        ),
                      ),
                      duration: const Duration(milliseconds: 200),
                      child: child,
                    ),
                    DefaultTextStyle(
                      style: base.merge(
                        TextStyle(
                          color: wellLabel,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                      child: child,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return UnconstrainedBox(
      constrainedAxis: Axis.horizontal,
      // No clip: the raised tab casts its shadow into the well.
      child: Padding(
        padding: padding,
        child: Stack(
          children: [
            if (selected >= 0)
              Positioned.fill(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final segment =
                        (width - (count - 1) * _separatorWidth) / count;
                    final start =
                        selected * (segment + _separatorWidth) - _thumbInset;
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // From the start edge, as the segments run: right to
                        // left in Arabic and Urdu.
                        AnimatedPositionedDirectional(
                          duration: _slide,
                          curve: Curves.easeOutCubic,
                          start: start.clamp(-_thumbInset, width),
                          width: segment + 2 * _thumbInset,
                          top: 0,
                          bottom: 0,
                          child: GameFace(
                            face: thumbFace,
                            outline: shiftLightness(palette.face, -0.12),
                            radius: 7,
                            lip: 2,
                            outlineWidth: 1.2,
                            shadows: const [
                              BoxShadow(
                                color: Color(0x2E000000),
                                blurRadius: 3,
                                offset: Offset(0, 1.5),
                              ),
                            ],
                            child: const SizedBox.expand(),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            // The labels keep their size in a larger window, as buttons do
            // (owner, 2026-12-03).
            MediaQuery.withNoTextScaling(
              child: _LabelHeight(
                minHeight: _minHeight,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: row,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// As tall as its child's labels on one line, and at least [minHeight] - the
/// Cupertino control measures its segments at an unbounded width, so a label
/// too long for a narrow segment wraps inside it without making it taller.
class _LabelHeight extends SingleChildRenderObjectWidget {
  const _LabelHeight({required this.minHeight, required super.child});

  final double minHeight;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderLabelHeight(minHeight);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderLabelHeight renderObject,
  ) {
    renderObject.minHeight = minHeight;
  }
}

class _RenderLabelHeight extends RenderProxyBox {
  _RenderLabelHeight(this._minHeight);

  double _minHeight;
  set minHeight(double value) {
    if (value == _minHeight) return;
    _minHeight = value;
    markNeedsLayout();
  }

  double _height() =>
      math.max(_minHeight, child?.getMaxIntrinsicHeight(double.infinity) ?? 0);

  @override
  double computeMinIntrinsicHeight(double width) => _height();

  @override
  double computeMaxIntrinsicHeight(double width) => _height();

  @override
  Size computeDryLayout(BoxConstraints constraints) =>
      constraints.constrain(Size(constraints.maxWidth, _height()));

  @override
  void performLayout() {
    final height = constraints.constrainHeight(_height());
    final childConstraints = BoxConstraints.tightFor(
      width: constraints.maxWidth,
      height: height,
    );
    child!.layout(childConstraints, parentUsesSize: true);
    size = constraints.constrain(child!.size);
  }
}

/// The well a [GameSegmentedControl] sits in: a recess in the theme's game
/// colour, darker at the top, with no outline. [borderWidth] keeps the room
/// the outlined well took, so nothing inside it moves.
BoxDecoration gameWellDecoration(
  BuildContext context, {
  required double radius,
}) {
  final palette = GamePalette.of(appThemeOf(context));
  return BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(
      color: const Color(0x00000000),
      width: AppConstants.adaptivePanelBorderWidth(context),
    ),
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const [0, 0.35, 1],
      colors: [shiftLightness(palette.well, -0.06), palette.well, palette.well],
    ),
    boxShadow: const [
      BoxShadow(
        color: Color(0x1AFFFFFF),
        blurRadius: 0,
        offset: Offset(0, 1.5),
      ),
    ],
  );
}
