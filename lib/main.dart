import 'package:flutter/material.dart';
import 'package:islami/home/home_screen.dart';
import 'package:islami/home/onBoarding_screen.dart';
import 'package:islami/provider/most_recent_provider.dart';
import 'package:islami/utiles/app_routes.dart';
import 'package:islami/utiles/app_theme.dart';
//import 'package:islami/widgets/hadeth_details.dart';
import 'package:islami/widgets/sura_detailsScreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => MostRecentProvider() ,
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       darkTheme: AppTheme.darkTheme,
       themeMode: ThemeMode.dark,
       debugShowCheckedModeBanner: false,
       initialRoute: AppRoutes.onBoadingRouteName,
       routes:{
        AppRoutes.HomeRouteName : (context) => HomeScreen(),
        AppRoutes.SuraDetailsRouteName : (context) => SuraDetails(),
        AppRoutes.onBoadingRouteName : (context) => OnboardingScreen(),
        //AppRoutes.HadethDetailsRouteName : (context) => HadethDetails()
       } ,
    );
  }
}
