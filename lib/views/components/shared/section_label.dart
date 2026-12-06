import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../../model/appearance_model.dart';

class SectionLabel extends StatelessWidget {
  final String text;

  const SectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.select((AppearanceModel model) => model.theme);
    return Padding(
      padding: const EdgeInsets.only(left: 2),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
          color: theme.mutedText,
        ),
      ),
    );
  }
}
