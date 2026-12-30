import 'package:material_ui/material_ui.dart';
import 'package:travio/pages/splash_pages.dart';
import 'package:travio/theme/theme_data.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: SplashPages(),
    );
  }
}