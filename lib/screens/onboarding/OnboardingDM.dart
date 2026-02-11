import 'package:evently_task/utils/AppAssets.dart';
class OnboardingDM{
  String imagePath;
  String headText;
  String essay;
  String textButton;

  OnboardingDM({required this.imagePath,required this.headText,required this.essay,required this.textButton});
}

List<OnboardingDM> onboardingList=[
  OnboardingDM(
      imagePath: AppAssets.onboarding1,
      headText: "Find Events That Inspire You",
      essay:  "Dive into a world of events crafted to fit \nyour unique interests. Whether you're into \nlive music, art workshops, professional \nnetworking, or simply discovering new \nexperiences, we have something for \neveryone. Our curated recommendations \nwill help you explore, connect, and make \nthe most of every opportunity around you.",
      textButton: "Next"
  ),
  OnboardingDM(
      imagePath: AppAssets.onboarding2,
      headText: "Effortless Event Planning",
      essay: "Take the hassle out of organizing events \nwith our all-in-one planning tools.\nFrom setting up invites and managing RSVPs to \nscheduling reminders and coordinating \ndetails, we’ve got you covered. Plan with \nease and focus on what matters – \ncreating an unforgettable experience for \nyou and your guests.",
      textButton: "Next"
  ),
  OnboardingDM(
      imagePath: AppAssets.onboarding3,
      headText: "Connect with Friends & Share \nMoments",
      essay: "Make every event memorable by sharing \nthe experience with others. Our platform \nlets you invite friends, keep everyone in the \nloop, and celebrate moments together. \nCapture and share the excitement with \nyour network, so you can relive the \nhighlights and cherish the memories.",
      textButton: "Get Started"
  )
];
List<String> imageDarkMode=[
  AppAssets.onboardingDark1,
  AppAssets.onboardingDark2,
  AppAssets.onboardingDark3,
];