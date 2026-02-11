import 'package:evently_task/screens/onboarding/buildButton.dart';
import 'package:evently_task/screens/onboarding/onboardingScreen.dart';
import 'package:evently_task/utils/AppAssets.dart';
import 'package:evently_task/utils/provider/themeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Onboarding extends StatefulWidget {
  static String routeName = "Screen1";
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  late ThemeProvider provider;
  late Size size;
  @override
  Widget build(BuildContext context) {
    provider=Provider.of(context);
    size=MediaQuery.of(context).size;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 26),
        child: Column(
          spacing: 14,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: size.height*0.03,),
            SizedBox(height: size.height*0.03, child: Image.asset(AppAssets.eventlySplash)),
            Expanded(
              child: Image.asset(
                  provider.themeProvider==ThemeMode.light?AppAssets.onboarding:AppAssets.onboardingDark,
                  fit: BoxFit.cover),
            ),
            Text(
              "Personalize Your Experience",
              style: Theme.of(context).textTheme.displayMedium,
            ),
            Text(
              "Choose your preferred theme and \nlanguage to get started with a \ncomfortable, tailored experience that suits \nyour style",
              style: Theme.of(context).textTheme.labelLarge,
            ),
            buildRowLanguage(),
            buildRowTheme(),
            BuildButton(text: "Let’s start", navigate: (){
              Navigator.restorablePushNamed(context, OnboardingScreen.routeName);
            })
          ],
        ),
      ),
    );
  }
  Widget buildRowLanguage() => Row(
    children: [
      Text("Language", style: Theme.of(context).textTheme.headlineLarge),
      Spacer(),
      ElevatedButton(
        onPressed: () {
          selectLanguage="en";
          setState(() {

          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: selectLanguage=="en"?Theme.of(context).primaryColor:Theme.of(context).colorScheme.secondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          )
        ),
        child: Text("English",
            style:selectLanguage=="en"?Theme.of(context).textTheme.titleSmall:Theme.of(context).textTheme.labelSmall
        ),
      ),
      SizedBox(width: 8),
      ElevatedButton(
        onPressed: () {
          selectLanguage="ar";
          setState(() {

          });
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: selectLanguage=="ar"?Theme.of(context).primaryColor:Theme.of(context).colorScheme.secondary,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)
            )
        ),
        child: Text("Arabic",
            style:selectLanguage=="ar"?Theme.of(context).textTheme.titleSmall:Theme.of(context).textTheme.labelSmall
        ),
      ),
    ],
  );
  Widget buildRowTheme() => Row(
    children: [
      Text("Theme", style: Theme.of(context).textTheme.headlineLarge),
      Spacer(),
      ElevatedButton(
        onPressed: () {
          provider.updateThemeProvider("light");
          selectTheme="light";
          setState(() {

          });
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: selectTheme=="light"?Theme.of(context).primaryColor:Theme.of(context).colorScheme.secondary,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)
            )
        ),
        child: Icon(Icons.sunny,
          color:selectTheme=="light"?Theme.of(context).colorScheme.secondary:Theme.of(context).primaryColor,
        )
      ),
      SizedBox(width: 8),
      ElevatedButton(
        onPressed: () {
          provider.updateThemeProvider("dark");
          selectTheme="dark";
          setState(() {

          });
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: selectTheme=="dark"?Theme.of(context).primaryColor:Theme.of(context).colorScheme.secondary,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)
            )
        ),
        child: Icon(Icons.nightlight_outlined,
          color:selectTheme=="dark"?Theme.of(context).colorScheme.secondary:Theme.of(context).primaryColor
        )
      ),
    ],
  );
  
}

 String selectLanguage ="en";
String selectTheme ="light";