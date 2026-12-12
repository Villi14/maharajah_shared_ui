import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maharajah_shared_ui/model/app_themes.dart';
import 'package:maharajah_shared_ui/views/components/shared/eval_graph.dart';

void main() {
  test('White at the top, or Black with fromBlack', () {
    expect(EvalGraph.topFraction(0.8, fromBlack: false), closeTo(0.2, 1e-9));
    expect(EvalGraph.topFraction(0.8, fromBlack: true), closeTo(0.8, 1e-9));
  });

  test('no chevron toward a side with no position left', () {
    expect(EvalGraph.cursorChevrons(position: 0, positions: 5), (back: false, forward: true));
    expect(EvalGraph.cursorChevrons(position: 4, positions: 5), (back: true, forward: false));
    expect(EvalGraph.positionAtFraction(0.5, 10), 5);
    expect(EvalGraph.positionAtFraction(1.7, 10), 10);
  });

  test('the curve stays between neighbouring positions', () {
    const values = [0.5, 0.55, 0.9, 0.9, 0.2, 0.25, 1.0, 0.0];
    final slopes = EvalGraph.curveSlopes(values);
    for (var i = 1; i < values.length; i++) {
      final a = values[i - 1], b = values[i];
      final low = (a < b ? a : b) - 1e-9, high = (a < b ? b : a) + 1e-9;
      for (var step = 0; step <= 20; step++) {
        final t = step / 20, u = 1 - t;
        final y = u * u * u * a +
            3 * u * u * t * (a + slopes[i - 1] / 3) +
            3 * u * t * t * (b - slopes[i] / 3) +
            t * t * t * b;
        expect(y, inInclusiveRange(low, high), reason: 'after position ${i - 1}, t $t');
      }
    }
    // a steady rise stays a straight line; one position has no curve
    for (final slope in EvalGraph.curveSlopes(const [0.1, 0.2, 0.3])) {
      expect(slope, closeTo(0.1, 1e-9));
    }
    expect(EvalGraph.curveSlopes(const [0.4]), [0]);
  });

  testWidgets('a tap moves to the position under it; gaps and marks draw', (tester) async {
    int? picked;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.rtl,
        child: Center(
          child: SizedBox(
            width: 208,
            child: EvalGraph(
              whiteShares: const [0.5, 0.6, null, 0.3, 0.9],
              marks: const [null, null, Color(0xFFFF0000)],
              theme: defaultAppTheme,
              height: 60,
              position: 4,
              onPositionChanged: (p) => picked = p,
              semanticsLabel: 'White 90 %',
            ),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    // time runs left to right in a right-to-left language too
    final graph = tester.getRect(find.byType(EvalGraph));
    await tester.tapAt(Offset(graph.left + 4, graph.center.dy));
    expect(picked, 0);
    await tester.tapAt(Offset(graph.left + 4 + 100, graph.center.dy));
    expect(picked, 2);
    expect(find.bySemanticsLabel('White 90 %'), findsOneWidget);
  });
}
