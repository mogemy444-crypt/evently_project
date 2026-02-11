import 'package:evently_task/utils/AppAssets.dart';
import 'package:evently_task/utils/provider/themeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventDetails extends StatefulWidget {
  static String routeName="eventDetails";
  const EventDetails({super.key});

  @override
  State<EventDetails> createState() => _EventDetailsState();
}

class _EventDetailsState extends State<EventDetails> {
  late ThemeData theme;
  late ThemeProvider provider;
  @override
  Widget build(BuildContext context) {
    theme=Theme.of(context);
    provider=Provider.of(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 30),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            buildHeader(),
            Image.asset(
                height:MediaQuery.of(context).size.height*0.23,
                fit: BoxFit.cover,
                provider.themeProvider==ThemeMode.light?AppAssets.sportLight:AppAssets.sportDark),
            Text("We’re going to play football ",style: theme.textTheme.headlineMedium,),
            buildDateCard(),
            Text("Description",style: theme.textTheme.headlineMedium,),
            buildDescription()
          ],
        ),
      ),
    );
  }

  Widget buildHeader() =>Row(
    children: [
      IconButton(
          onPressed: (){
            Navigator.pop(context);
          },
          style: IconButton.styleFrom(
              backgroundColor: theme.colorScheme.secondary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)
              )
          ),
          icon: Icon(Icons.arrow_back_ios_new)),
      Spacer(flex: 2,),
      Text("Event details",style: theme.textTheme.headlineMedium,),
      Spacer(),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
              onPressed: (){
                Navigator.pop(context);
              },
              style: IconButton.styleFrom(
                  backgroundColor: theme.colorScheme.secondary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                  )
              ),
              icon: Icon(Icons.edit)),
          IconButton(
              onPressed: (){
                Navigator.pop(context);
              },
              style: IconButton.styleFrom(
                  backgroundColor: theme.colorScheme.secondary,
                  foregroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                  )
              ),
              icon: Icon(Icons.delete_outline_outlined)),
        ],
      ),
    ],
  );

  Widget buildDateCard()=>Container(
    padding: EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(
      color: theme.colorScheme.secondary,
      border: Border.all(
        width: 1,
        color: Color(0xffF0F0F0)
      ),
      borderRadius: BorderRadius.circular(16)
    ),
    child: ListTile(
      leading: IconButton(
          onPressed: (){
            Navigator.pop(context);
          },
          style: IconButton.styleFrom(
              backgroundColor: theme.colorScheme.secondaryContainer,
              foregroundColor: theme.primaryColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)
              )
          ),
          icon: Icon(Icons.edit_calendar_outlined),
      ),
      title: Text("21 January ",style: theme.textTheme.headlineSmall,),
      subtitle: Text("12:12 PM",style: theme.textTheme.labelLarge,),
    ),
  );

  Widget buildDescription()=>Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: theme.colorScheme.secondary,
          border: Border.all(
              width: 1,
              color: Color(0xffF0F0F0)
          ),
          borderRadius: BorderRadius.circular(16)
      ),
    child: Text(
      "Lorem ipsum dolor sit amet consectetur. \nulputate eleifend suscipit eget neque \nsenectus a. Nulla at non malesuada odio \nduis lectus amet nisi sit. Risus hac enim \nmaecenas auctor et. At cras massa diam \nporta facilisi lacus purus. Iaculis eget quis ut \namet. Sit ac malesuada nisi quis  feugiat.",
      style: theme.textTheme.labelMedium,
    ),
  );
}