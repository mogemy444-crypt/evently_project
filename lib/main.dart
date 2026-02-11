import 'package:evently_task/screens/eventDetails/eventDetails.dart';
import 'package:evently_task/screens/onboarding/onboarding.dart';
import 'package:evently_task/screens/onboarding/onboardingScreen.dart';
import 'package:evently_task/screens/splash/splash.dart';
import 'package:evently_task/utils/AppTheme.dart';
import 'package:evently_task/utils/provider/themeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
      create: (_)=>ThemeProvider(),
      child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {
 late ThemeProvider provider;
  @override
  Widget build(BuildContext context) {
    provider=Provider.of(context);
    return MaterialApp(
      theme: AppTheme.lightMode,
      darkTheme: AppTheme.darkMode,
      themeMode: provider.themeProvider,
      routes: {
        Onboarding.routeName:(_)=>Onboarding(),
        Splash.routeName:(_)=>Splash(),
        OnboardingScreen.routeName:(_)=>OnboardingScreen(),
        EventDetails.routeName:(_)=>EventDetails()
      },
      initialRoute: EventDetails.routeName,
    );
  }

}
