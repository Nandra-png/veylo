import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/design/design.dart';
import 'app_pages.dart';

class VeyloApp extends StatelessWidget {
  const VeyloApp({super.key, required this.initialRoute});

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Veylo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: initialRoute,
      getPages: AppPages.pages,
      defaultTransition: Transition.cupertino,
      transitionDuration: AppMotion.base,
    );
  }
}
