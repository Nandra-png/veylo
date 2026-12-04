import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/design/design.dart';
import '../features/shell/shell_page.dart';
import 'app_pages.dart';

class VeyloApp extends StatelessWidget {
  const VeyloApp({super.key, required this.initialRoute});

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    final pages = [...AppPages.pages];
    final initialPage = pages.firstWhere(
      (page) => page.name == initialRoute,
      orElse: () => pages.first,
    );
    pages
      ..remove(initialPage)
      ..insert(0, initialPage);

    return GetMaterialApp(
      title: 'Veylo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: initialPage.page(),
      getPages: AppPages.pages,
      unknownRoute: GetPage(
        name: '/404',
        page: () => const ShellPage(initialIndex: 0),
      ),
      defaultTransition: Transition.fade,
      transitionDuration: AppMotion.base,
    );
  }
}
