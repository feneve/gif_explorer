import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/errors/app_error.dart';
import 'package:gif_explorer/app/core/l10n/app_error_l10n.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/controller/states/explorer_state.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/widget/gif_grade_widget.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';


class TrendingContentWidget extends StatelessWidget {
  const TrendingContentWidget({
    required this.state,
    required this.onRetry,
    required this.onGifTap,
    super.key,
  });

  final ExplorerState state;
  final VoidCallback onRetry;
  final ValueChanged<Gif> onGifTap;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);

    switch (state.stateEnum) {
      case ExplorerStateEnum.initial:
      case ExplorerStateEnum.loading:
        return const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          ),
        );

      case ExplorerStateEnum.success:
        return GifGridWidget(gifs: state.gifs, onGifTap: onGifTap);

      case ExplorerStateEnum.empty:
        return SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Text(
                l10n.emptyGifs,
                style: TextStyle(color: colors.textMuted),
              ),
            ),
          ),
        );

      case ExplorerStateEnum.error:
        return SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  (state.error ?? AppError.loadGifs).label(l10n),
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
          ),
        );
    }
  }
}
