import 'package:get/get.dart';

import '../../app/routes.dart';

class ShellController extends GetxController {
  int get currentIndex {
    return switch (Get.currentRoute) {
      Routes.lens => 1,
      Routes.response => 2,
      _ => 0,
    };
  }

  void goTo(int index) {
    final route = switch (index) {
      1 => Routes.lens,
      2 => Routes.response,
      _ => Routes.home,
    };
    if (Get.currentRoute != route) Get.offNamed(route);
  }
}
