import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/errors/app_error.dart';
import 'package:gif_explorer/app/core/l10n/app_error_l10n.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class FavoriteErrorView extends StatelessWidget {
  const FavoriteErrorView({
    required this.error,
    required this.onRetry,
    super.key,
  });

  final AppError? error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            error?.label(l10n) ?? l10n.loadFavoritesError,
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.textMuted),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: onRetry,
            child: Text(l10n.retry),
          ),
        ],
      ),
    );
  }
}
