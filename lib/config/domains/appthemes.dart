import 'package:chat/config/domains/appcolors.dart';
import 'package:flutter/material.dart';

class AppThemes {
  // ---------------- LIGHT THEME ----------------
  static final ThemeData lightthemedata = ThemeData(
    scaffoldBackgroundColor: AppColors.scaffoldlightmode,
    brightness: Brightness.light,
    textTheme: TextTheme(
      bodySmall: TextStyle(fontSize: 12, fontFamily: "regular", color: AppColors.textlightmode),
      bodyMedium: TextStyle(fontSize: 16, fontFamily: "semibold", color: AppColors.textlightmode),
      bodyLarge: TextStyle(fontSize: 20, fontFamily: "bold", color: AppColors.textlightmode),
      headlineSmall: TextStyle(fontSize: 20, fontFamily: "regular", color: AppColors.textlightmode),
      headlineMedium: TextStyle(fontSize: 24, fontFamily: "semibold", color: AppColors.textlightmode),
      headlineLarge: TextStyle(fontSize: 28, fontFamily: "bold", color: AppColors.textlightmode),
      titleSmall: TextStyle(fontSize: 14, fontFamily: "semibold", color: AppColors.textlightmode),
      titleMedium: TextStyle(fontSize: 18, fontFamily: "bold", color: AppColors.textlightmode),
      titleLarge: TextStyle(fontSize: 22, fontFamily: "bold", color: AppColors.textlightmode),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttonlightmode,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        textStyle: TextStyle(fontSize: 18, fontFamily: "bold"),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.scaffoldlightmode,
      centerTitle: true,
      titleTextStyle: TextStyle(fontFamily: "bold", fontSize: 22, color: AppColors.textlightmode),
    ),
    navigationBarTheme: NavigationBarThemeData(
      iconTheme: WidgetStateProperty.all(
       IconThemeData(
         color: Colors.white,
       )
      )
    ),
    cardTheme: CardThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
    ),
  );

  // ---------------- DARK THEME ----------------
  static final ThemeData darkthemedata = ThemeData(
    scaffoldBackgroundColor: AppColors.scaffolddarkmode,
    brightness: Brightness.dark,
    textTheme: TextTheme(
      bodySmall: TextStyle(fontSize: 12, fontFamily: "regular", color: AppColors.textdarkmode),
      bodyMedium: TextStyle(fontSize: 16, fontFamily: "semibold", color: AppColors.textdarkmode),
      bodyLarge: TextStyle(fontSize: 20, fontFamily: "bold", color: AppColors.textdarkmode),
      headlineSmall: TextStyle(fontSize: 20, fontFamily: "regular", color: AppColors.textdarkmode),
      headlineMedium: TextStyle(fontSize: 24, fontFamily: "semibold", color: AppColors.textdarkmode),
      headlineLarge: TextStyle(fontSize: 28, fontFamily: "bold", color: AppColors.textdarkmode),
      titleSmall: TextStyle(fontSize: 14, fontFamily: "semibold", color: AppColors.textdarkmode),
      titleMedium: TextStyle(fontSize: 18, fontFamily: "bold", color: AppColors.textdarkmode),
      titleLarge: TextStyle(fontSize: 22, fontFamily: "bold", color: AppColors.textdarkmode),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.buttondarkmode,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        textStyle: TextStyle(fontSize: 18, fontFamily: "bold"),
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.scaffolddarkmode,
      centerTitle: true,
      titleTextStyle: TextStyle(fontFamily: "bold", fontSize: 22, color: AppColors.textdarkmode),
    ),
      cardTheme: CardThemeData(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
      ),
    navigationBarTheme: NavigationBarThemeData(
        iconTheme: WidgetStateProperty.all(
            IconThemeData(
                color: Colors.white
            )
        )
    ),
  );
}
