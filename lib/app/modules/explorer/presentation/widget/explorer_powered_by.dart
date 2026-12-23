import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class ExplorerPoweredBy extends StatelessWidget {
  const ExplorerPoweredBy({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Center(
        child: Text(
          l10n.poweredByGiphy,
          style: TextStyle(color: colors.textMuted),
        ),
      ),
    );
  }
}
