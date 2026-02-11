import 'package:evently_task/screens/onboarding/onboardingScreen.dart';
import 'package:flutter/material.dart';

class BuildButton extends StatefulWidget {
  final String text;
  final Function navigate;
  const BuildButton({super.key,required this.text,required this.navigate});

  @override
  State<BuildButton> createState() => _BuildButtonState();
}

class _BuildButtonState extends State<BuildButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: (){
        widget.navigate();
      },
      style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(10),
          backgroundColor: Theme.of(context).primaryColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)
          )
      ),
      child: Text(widget.text,style: Theme.of(context).textTheme.displaySmall,),
    );
  }
}
