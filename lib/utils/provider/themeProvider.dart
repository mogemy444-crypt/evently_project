import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier{
   ThemeMode themeProvider=ThemeMode.light;
   void updateThemeProvider(String newThemeProvider){
     themeProvider=newThemeProvider=="dark"?ThemeMode.dark:ThemeMode.light;
     notifyListeners();
   }
}