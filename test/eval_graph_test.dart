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
