import 'package:evently_task/screens/onboarding/onboarding.dart';
import 'package:evently_task/utils/AppAssets.dart';
import 'package:evently_task/utils/provider/themeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Splash extends StatefulWidget {
  static String routeName="Splash";
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  late ThemeProvider provider;
  @override
  void initState() {
    super.initState();
    Future.delayed(
      Duration(seconds: 3),
          () => {Navigator.pushReplacementNamed(context, Onboarding.routeName)},
    );
  }
  @override
  Widget build(BuildContext context) {
    provider=Provider.of(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(36),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: MediaQuery.of(context).size.height*0.1,),
            Image.asset(provider.themeProvider==ThemeMode.light?AppAssets.eventlySplash:AppAssets.eventlySplashDark),
            Image.asset(provider.themeProvider==ThemeMode.light?AppAssets.eventlySplashLogo:AppAssets.eventlySplashLogoDark),
          ],
        ),
      ),
    );
  }
}
