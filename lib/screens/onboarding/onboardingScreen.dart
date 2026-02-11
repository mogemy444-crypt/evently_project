import 'package:evently_task/screens/onboarding/OnboardingDM.dart';
import 'package:evently_task/screens/onboarding/buildButton.dart';
import 'package:evently_task/utils/AppAssets.dart';
import 'package:evently_task/utils/provider/themeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatefulWidget {
  static String routeName="Onboarding1";
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late ThemeProvider provider;
  late Size size;
  int index=0;
  @override
  Widget build(BuildContext context) {
    provider=Provider.of(context);
    size=MediaQuery.of(context).size;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 26),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(height: size.height*0.03,),
            Row(
              mainAxisAlignment:MainAxisAlignment.spaceBetween,
              children: [
                index==0?SizedBox(width: 46):
                IconButton(
                        onPressed: (){
                          index--;
                          setState(() {

                          });
                        },
                        style: IconButton.styleFrom(
                         backgroundColor: Theme.of(context).colorScheme.secondary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)
                          )
                        ),
                        icon: Icon(Icons.arrow_back_ios_new)),
                SizedBox(height: 28, child: Image.asset(AppAssets.eventlySplash)),
                index==2?
                 SizedBox(width: 74,)
                :ElevatedButton(
                  onPressed: (){
                    index=2;
                    setState(() {

                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.secondary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                    )
                  ),
                  child: Text("Skip",style: Theme.of(context).textTheme.headlineLarge,),
                )
              ],
            ),
            Image.asset(
                provider.themeProvider==ThemeMode.light?onboardingList[index].imagePath
                :imageDarkMode[index],
                fit: BoxFit.cover
            ),
            Text(
              onboardingList[index].headText,
              style: Theme.of(context).textTheme.displayMedium,
            ),
            Text(
                onboardingList[index].essay,
                style: Theme.of(context).textTheme.labelLarge,
            ),
            BuildButton(text:onboardingList[index].textButton,
                navigate: (){
                   if(index<2&&index>=0){
                     index++;
                     setState(() {

                     });
                   }
                   if(index==2){

                   }
                }
            ),
          ],
        ),
      ),
    );
  }
}
