import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class CategoryPill extends StatelessWidget {
  const CategoryPill({
    required this.label,
    required this.onTap,
    super.key,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Material(
        color: colors.surfaceVariant,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Center(
              child: Text(label, style: TextStyle(color: colors.text)),
            ),
          ),
        ),
      ),
    );
  }
}
