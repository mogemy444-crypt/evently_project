import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightMode=ThemeData(
      iconTheme: IconThemeData(
        color: Color(0xff0E3A99),
      ),
    primaryColor: Color(0xff0E3A99),
    scaffoldBackgroundColor: Color(0xffF4F7FF),
    textTheme: TextTheme(
      displayMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Color(0xff1C1C1C),
      ),
      displaySmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: Colors.white
      ),
      headlineLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Color(0xff0E3A99)
      ),
      headlineMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Color(0xff1C1C1C)
      ),
      headlineSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xff1C1C1C)
      ),
      labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Color(0xff686868)
      ),
      labelMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xff1C1C1C)
      ),
      labelSmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xff0E3A99)
      ),
      titleSmall:TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xffFFFFFF)
      ),

    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xff0E3A99),
      primary: Color(0xff0E3A99),
      onPrimary: Color(0xffFFFFFF),
      secondary: Color(0xffFFFFFF),
      secondaryContainer: Color(0xffF4F7FF),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xff0E3A99),
      )
    )
  );
  static ThemeData darkMode=ThemeData(
    iconTheme: IconThemeData(
      color: Colors.white,
    ),
    textTheme: TextTheme(
      displayMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Color(0xffFFFFFF),
      ),
      displaySmall: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: Colors.white
      ),
      headlineLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Colors.white
      ),
      headlineMedium: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Color(0xffFFFFFF)
      ),
      headlineSmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xffFFFFFF)
      ),
      labelLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Color(0xff686868)
      ),
      labelMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xffD6D6D6)
      ),
      labelSmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xffFFFFFF)
      ),
      titleSmall:TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xffFFFFFF)
      ),
    ),
    primaryColor: Color(0xff457AED),
    scaffoldBackgroundColor: Color(0xff000F30),
      colorScheme: ColorScheme.fromSeed(
        seedColor: Color(0xff457AED),
        primary: Color(0xff457AED),
        secondary: Color(0xff001440),
        secondaryContainer: Color(0xff001440),
      ),
    elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xff457AED),
        )
  )
  );

}