import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/modules/viewer/presentation/pages/viewer_pages.dart';
import 'package:gif_explorer/app/shared/domain/entities/gif.dart';

final viewerModule = createModule(
  path: '/viewer',
  register: (c) {
    c.route(
      '/',
      child: (context, state) {
        final gif = state.arguments as Gif;
        return ViewerPage(gif: gif);
      },
    );
  },
);
