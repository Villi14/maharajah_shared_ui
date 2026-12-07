import 'package:flutter/widgets.dart';

import '../../../model/app_constants.dart';

class WideSplitLayout extends StatelessWidget {
  const WideSplitLayout({
    super.key,
    required this.left,
    required this.right,
    this.gap = AppConstants.sectionGapXL,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  final Widget left;
  final Widget right;
  final double gap;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Expanded(child: left),
        SizedBox(width: gap),
        Expanded(child: right),
      ],
    );
  }
}
