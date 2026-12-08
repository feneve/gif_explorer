import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/modules/viewer/presentation/controller/viewer_controller.dart';
import 'package:gif_explorer/app/modules/viewer/presentation/pages/viewer_pages.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';

final viewerModule = createModule(
  path: '/viewer',
  register: (c) {
    c.route(
      '/',
      provide: (s) => s.addListenable<ViewerController>(
        ViewerController.new,
        (controller) => controller,
        (controller) => controller.dispose(),
      ),
      child: (context, state) {
        final gif = state.arguments as Gif;
        return ViewerPage(gif: gif);
      },
    );
  },
);