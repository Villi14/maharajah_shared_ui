import 'package:flutter/widgets.dart';

import '../../../model/app_colors.dart';

export '../../../model/game_palette.dart';

/// [color] [delta] lighter (or darker, below 0) in HSL.
Color shiftLightness(Color color, double delta) {
  final hsl = HSLColor.fromColor(color);
  return hsl
      .withLightness((hsl.lightness + delta).clamp(0.0, 1.0))
      .toColor()
      .withValues(alpha: color.a);
}

/// The outline drawn around a label as shadows on one [Text], so a finder
/// still sees a single widget with the label's text: eight directions at
/// [width], plus a drop under it.
List<Shadow> outlinedLabelShadows(Color outline, {double width = 1.6}) {
  const directions = [
    Offset(1, 0),
    Offset(-1, 0),
    Offset(0, 1),
    Offset(0, -1),
    Offset(0.71, 0.71),
    Offset(-0.71, 0.71),
    Offset(0.71, -0.71),
    Offset(-0.71, -0.71),
  ];
  return [
    for (final d in directions)
      Shadow(color: outline, offset: d * width, blurRadius: 0.4),
    Shadow(color: outline, offset: Offset(0, width * 1.9), blurRadius: 0.6),
  ];
}

/// A face with a dark outline, a lip under it and a rim of light on top.
/// The lip lies inside the box, so it takes no room the flat panel did not.
BoxDecoration gameOutlineDecoration({
  required Color outline,
  required double radius,
  List<BoxShadow>? shadows,
}) {
  return BoxDecoration(
    color: outline,
    borderRadius: BorderRadius.circular(radius),
    boxShadow: shadows,
  );
}

class GameFace extends StatelessWidget {
  const GameFace({
    super.key,
    required this.face,
    required this.outline,
    required this.radius,
    required this.child,
    this.lip = 3,
    this.sink = 0,
    this.outlineWidth = 2.2,
    this.shadows = gameDropShadows,
    this.rim = true,
  });

  final Color face;
  final Color outline;
  final double radius;
  final Widget child;

  /// The lip's height at rest; [sink] of it is taken back while pressed.
  final double lip;
  final double sink;
  final double outlineWidth;
  final List<BoxShadow>? shadows;
  final bool rim;

  @override
  Widget build(BuildContext context) {
    final inner = (radius - outlineWidth).clamp(0.0, radius);
    final innerRadius = BorderRadius.circular(inner);
    return DecoratedBox(
      decoration: gameOutlineDecoration(
        outline: outline,
        radius: radius,
        shadows: shadows,
      ),
      child: Padding(
        padding: EdgeInsets.all(outlineWidth),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: shiftLightness(face, -0.14),
            borderRadius: innerRadius,
          ),
          child: Padding(
            padding: EdgeInsets.only(top: sink, bottom: lip - sink),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: innerRadius,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, 0.5, 1],
                  colors: [shiftLightness(face, 0.03), face, face],
                ),
              ),
              child: Stack(
                children: [
                  if (rim)
                    Positioned(
                      left: inner * 0.6,
                      right: inner * 0.6,
                      top: 2,
                      height: 1.6,
                      child: IgnorePointer(
                        child: ColoredBox(
                          color: AppColors.white.withValues(alpha: 0.10),
                        ),
                      ),
                    ),
                  child,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The drop shadow of a game face: short and dark, so the button stands on
/// the screen. Inside [panelShadowRoom].
const List<BoxShadow> gameDropShadows = [
  BoxShadow(color: Color(0x26000000), blurRadius: 4, offset: Offset(0, 2)),
];
