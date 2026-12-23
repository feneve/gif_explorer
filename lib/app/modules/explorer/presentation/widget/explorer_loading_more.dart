import 'package:flutter/material.dart';

class ExplorerLoadingMore extends StatelessWidget {
  const ExplorerLoadingMore({super.key});

  @override
  Widget build(BuildContext context) {
    return const SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
