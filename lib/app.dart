

import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:travio/pages/splash_pages.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashPages(),
    );
  }
}