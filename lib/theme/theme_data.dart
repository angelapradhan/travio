

import 'package:material_ui/material_ui.dart';

ThemeData getApplicationTheme() {
  const Color creamBg = Color(0xFFFCF9F6);
  const Color brownPrimary = Color(0xFF4A2511);
  const Color brownDark = Color(0xFF2B1B10);

  return ThemeData(
    useMaterial3: true,
    fontFamily: 'PlusJakartaSans Regular',
    scaffoldBackgroundColor: creamBg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: brownPrimary,
      primary: brownPrimary,
      surface: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: brownPrimary,
        foregroundColor: Colors.white,
        textStyle: const TextStyle(
          fontFamily: 'PlusJakartaSans SemiBold',
          fontSize: 15,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: creamBg,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(
        fontFamily: 'PlusJakartaSans Bold',
        fontSize: 18,
        color: brownDark,
      ),
    ),
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontFamily: 'PlusJakartaSans Bold',
        color: brownDark,
      ),
      titleMedium: TextStyle(
        fontFamily: 'PlusJakartaSans SemiBold',
        color: brownDark,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'PlusJakartaSans Regular',
        color: brownDark,
      ),
    ),
  );
}