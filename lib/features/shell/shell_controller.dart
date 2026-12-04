import 'package:get/get.dart';

class ShellController extends GetxController {
  final index = 0.obs;

  void setIndex(int value) {
    if (index.value == value) return;
    index.value = value;
  }
}
