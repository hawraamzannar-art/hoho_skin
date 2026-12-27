import 'package:flutter/material.dart';
import 'package:hoho_skin/core/constants/app_text_styles.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.onViewAll});
  final String title;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 12, 8),
        child: Row(children: [
          Expanded(child: Text(title, style: AppText.title)),
          if (onViewAll != null)
            TextButton(onPressed: onViewAll, child: const Text('View all')),
        ]),
      );
}
