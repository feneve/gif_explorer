import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class ViewerGifTitle extends StatelessWidget {
  const ViewerGifTitle({
    required this.title,
    super.key,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);

    return Text(
      title.isEmpty ? l10n.untitledGif : title,
      style: TextStyle(
        color: colors.text,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
