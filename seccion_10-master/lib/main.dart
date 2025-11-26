import 'package:flutter/material.dart';
import 'package:flutter_widgets_app_finseccion10/config/router/app_router.dart';
import 'package:flutter_widgets_app_finseccion10/config/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Widgets',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      theme: AppTheme(selectedColor: 8).getTheme(),
    );
  }
}
