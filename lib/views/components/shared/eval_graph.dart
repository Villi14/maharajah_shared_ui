import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../model/app_themes.dart';

/// As bright as a colour gets (owner, 2026-11-05); the dark edge keeps it on a
/// light panel. The site's graph has the same two.
const Color kEvalGraphCursor = Color(0xFFFFE600);
const Color kEvalGraphCursorEdge = Color(0xFF1A1A1A);

/// Each side's share of the height in its pieces' colour, so the graph says
/// who is better without a legend; the line and the level between them in a
/// grey that shows on both.
const Color kEvalGraphWhite = Color(0xFFF2F2F2);
const Color kEvalGraphBlack = Color(0xFF141414);
const Color kEvalGraphLine = Color(0xFF8A8A8A);

/// The expected result over a game: White's at 100 % at the top, as on
/// /Admin/Match, or, with [fromBlack], Black's, so that a line going up is
/// always that player doing better (owner, 2026-11-05). Under the line the
/// share of the side at the top is filled in its pieces' colour, above it the
/// other side's, so White's part is white and Black's black. The dashed line is
/// level, a dot in [marks]' colour on the position after a marked move, and,
/// where the moves can be walked, the cursor on the position on the board. The
/// width stands for the whole game from the start, so the line grows as the
/// game goes on. The line is a smooth curve through every position's share
/// ([curveSlopes]). Time goes left to right in every language, as in the admin's
/// graph. A tap or a drag moves the cursor, and the board and the move list
/// with it.
///
/// Maharajah_ui's ReviewGraph (a reviewed game) and Akhara's live games draw
/// it; each app turns its own evaluations into [whiteShares].
class EvalGraph extends StatelessWidget {
  /// White's expected result (0..1) in every position, the start first; null
  /// where it is not known yet, which leaves a gap in the line.
  final List<double?> whiteShares;

  final AppTheme theme;
  final double height;

  /// The position on the board: the number of moves played from the start.
  final int position;
  final ValueChanged<int> onPositionChanged;

  /// Whether a tap or a drag can move the cursor now (during a Maharajah game
  /// only on a pause). The cursor promises it, so it is drawn only then
  /// (owner, 2026-11-04).
  final bool canBrowse;

  /// Black's chances at the top: a game against the AI played as Black.
  final bool fromBlack;

  /// One entry per move: the colour of its dot, or null for none.
  final List<Color?> marks;

  /// What a screen reader says for the graph; null leaves it unlabelled.
  final String? semanticsLabel;

  const EvalGraph({
    super.key,
    required this.whiteShares,
    required this.theme,
    required this.height,
    required this.position,
    required this.onPositionChanged,
    this.canBrowse = true,
    this.fromBlack = false,
    this.marks = const [],
    this.semanticsLabel,
  });

  /// Height of [share] (White's) as a fraction from the top of the graph.
  static double topFraction(double share, {required bool fromBlack}) =>
      fromBlack ? share : 1 - share;

  /// Which of the cursor's chevrons to draw: a side with no position left to
  /// go to has none.
  static ({bool back, bool forward}) cursorChevrons({
    required int position,
    required int positions,
  }) => (back: position > 0, forward: position < positions - 1);

  /// The position (moves played from the start) nearest to [fraction] of the
  /// way along a game of [moveCount] moves.
  static int positionAtFraction(double fraction, int moveCount) =>
      (fraction.clamp(0.0, 1.0) * moveCount).round();

  /// The slope (per position) of the curve at each of [values], one position
  /// apart: a monotone cubic (Fritsch and Carlson). The curve goes through
  /// every value and never above or below two neighbours between them, so it
  /// shows no advantage that was not there.
  static List<double> curveSlopes(List<double> values) {
    final slopes = List<double>.filled(values.length, 0);
    if (values.length < 2) return slopes;
    final steps = [
      for (var i = 1; i < values.length; i++) values[i] - values[i - 1],
    ];
    slopes.first = steps.first;
    slopes.last = steps.last;
    for (var i = 1; i < steps.length; i++) {
      final before = steps[i - 1], after = steps[i];
      // Level at a peak, a dip and a flat stretch; else the harmonic mean.
      if (before * after > 0) {
        slopes[i] = 2 * before * after / (before + after);
      }
    }
    return slopes;
  }

  @override
  Widget build(BuildContext context) {
    final moveCount = math.max(0, whiteShares.length - 1);
    return Semantics(
      label: semanticsLabel,
      excludeSemantics: semanticsLabel != null,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double width = constraints.maxWidth;
          void goTo(Offset local) => onPositionChanged(
            positionAtFraction(
              (local.dx - _EvalGraphPainter.inset) /
                  (width - 2 * _EvalGraphPainter.inset),
              moveCount,
            ),
          );
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (details) => goTo(details.localPosition),
            // The move that starts a drag is reported only here, not as an
            // update.
            onHorizontalDragStart: (details) => goTo(details.localPosition),
            onHorizontalDragUpdate: (details) => goTo(details.localPosition),
            child: CustomPaint(
              size: Size(width, height),
              painter: _EvalGraphPainter(
                shares: whiteShares,
                marks: marks,
                position: position,
                theme: theme,
                canBrowse: canBrowse,
                fromBlack: fromBlack,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EvalGraphPainter extends CustomPainter {
  final List<double?> shares;
  final List<Color?> marks;
  final int position;
  final AppTheme theme;
  final bool canBrowse;
  final bool fromBlack;

  const _EvalGraphPainter({
    required this.shares,
    required this.marks,
    required this.position,
    required this.theme,
    required this.canBrowse,
    required this.fromBlack,
  });

  // The share runs edge to edge, so a dot at 0 % or 100 % needs the room.
  static const double inset = 4;
  static const double _chevronGap = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final frame = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(4),
    );
    canvas.drawRRect(frame, Paint()..color = theme.surfaceShade);
    canvas.drawRRect(
      frame,
      Paint()
        ..color = theme.panelBorder
        ..style = PaintingStyle.stroke,
    );

    void paintLevel(Color color) {
      final double midY = size.height / 2;
      final levelPaint = Paint()
        ..color = color
        ..strokeWidth = 1;
      for (double x = 0; x < size.width; x += 6) {
        canvas.drawLine(Offset(x, midY), Offset(x + 3, midY), levelPaint);
      }
    }

    if (shares.length < 2) {
      paintLevel(theme.foregroundMuted);
      return;
    }
    double xAt(int i) =>
        inset + i * (size.width - 2 * inset) / (shares.length - 1);
    double yAt(double share) =>
        inset +
        EvalGraph.topFraction(share, fromBlack: fromBlack) *
            (size.height - 2 * inset);

    // Positions not known yet leave gaps: a review publishes a move once both
    // its positions are known, a live engine may give no score.
    var run = <int>[];
    void flush() {
      if (run.length > 1) _paintRun(canvas, size, run, xAt, yAt);
      run = [];
    }

    for (var i = 0; i < shares.length; i++) {
      if (shares[i] == null) {
        flush();
      } else {
        run.add(i);
      }
    }
    canvas.save();
    canvas.clipRRect(frame);
    flush();
    canvas.restore();
    // Over the fills, where it shows on both.
    paintLevel(kEvalGraphLine);

    for (var ply = 0; ply < marks.length && ply + 1 < shares.length; ply++) {
      final color = marks[ply];
      final share = shares[ply + 1];
      if (color == null || share == null) continue;
      canvas.drawCircle(
        Offset(xAt(ply + 1), yAt(share)),
        3,
        Paint()..color = color,
      );
    }

    if (!canBrowse) return;

    final double cursorX = xAt(position.clamp(0, shares.length - 1));
    canvas.drawLine(
      Offset(cursorX, 0),
      Offset(cursorX, size.height),
      Paint()
        ..color = kEvalGraphCursorEdge
        ..strokeWidth = 4,
    );
    canvas.drawLine(
      Offset(cursorX, 0),
      Offset(cursorX, size.height),
      Paint()
        ..color = kEvalGraphCursor
        ..strokeWidth = 2.5,
    );
    final chevrons = EvalGraph.cursorChevrons(
      position: position,
      positions: shares.length,
    );
    if (chevrons.back) _paintChevron(canvas, size, cursorX, -1);
    if (chevrons.forward) _paintChevron(canvas, size, cursorX, 1);
  }

  /// "<" or ">" beside the cursor, halfway up, where a level game's line runs:
  /// the dark edge keeps it apart from that line.
  void _paintChevron(Canvas canvas, Size size, double x, int direction) {
    final double half = math.min(5, size.height * 0.25);
    final double midY = size.height / 2;
    final double tip = x + direction * (_chevronGap + half);
    final double back = x + direction * _chevronGap;
    final chevron = Path()
      ..moveTo(back, midY - half)
      ..lineTo(tip, midY)
      ..lineTo(back, midY + half);
    Paint stroke(Color color, double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(chevron, stroke(kEvalGraphCursorEdge, 5));
    canvas.drawPath(chevron, stroke(kEvalGraphCursor, 2.5));
  }

  void _paintRun(
    Canvas canvas,
    Size size,
    List<int> run,
    double Function(int) xAt,
    double Function(double) yAt,
  ) {
    final line = Path()..moveTo(xAt(run.first), yAt(shares[run.first]!));
    final slopes = EvalGraph.curveSlopes([for (final i in run) shares[i]!]);
    for (var k = 1; k < run.length; k++) {
      final from = run[k - 1], to = run[k];
      final double third = (xAt(to) - xAt(from)) / 3;
      line.cubicTo(
        xAt(from) + third,
        yAt(shares[from]! + slopes[k - 1] / 3),
        xAt(to) - third,
        yAt(shares[to]! - slopes[k] / 3),
        xAt(to),
        yAt(shares[to]!),
      );
    }
    // The side at the top owns the part under the line.
    final below = Path.from(line)
      ..lineTo(xAt(run.last), size.height)
      ..lineTo(xAt(run.first), size.height)
      ..close();
    final above = Path.from(line)
      ..lineTo(xAt(run.last), 0)
      ..lineTo(xAt(run.first), 0)
      ..close();
    canvas.drawPath(
      below,
      Paint()..color = fromBlack ? kEvalGraphBlack : kEvalGraphWhite,
    );
    canvas.drawPath(
      above,
      Paint()..color = fromBlack ? kEvalGraphWhite : kEvalGraphBlack,
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = kEvalGraphLine
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_EvalGraphPainter old) =>
      old.position != position ||
      old.canBrowse != canBrowse ||
      old.fromBlack != fromBlack ||
      old.theme != theme ||
      !_same(old.shares, shares) ||
      !_same(old.marks, marks);

  static bool _same<T>(List<T> a, List<T> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; ++i) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
