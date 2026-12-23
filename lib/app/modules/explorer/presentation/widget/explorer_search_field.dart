import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/errors/app_error.dart';
import 'package:gif_explorer/app/core/l10n/app_error_l10n.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class ExplorerSearchField extends StatelessWidget {
  const ExplorerSearchField({
    required this.searchInputError,
    required this.onSubmitted,
    super.key,
  });

  final AppError? searchInputError;
  final ValueChanged<String> onSubmitted;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: TextField(
        textInputAction: TextInputAction.search,
        onSubmitted: onSubmitted,
        decoration: InputDecoration(
          hintText: l10n.searchHint,
          hintStyle: TextStyle(color: colors.textMuted),
          prefixIcon: Icon(Icons.search, color: colors.textMuted),
          errorText: searchInputError?.label(l10n),
          filled: true,
          fillColor: colors.surfaceVariant,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
