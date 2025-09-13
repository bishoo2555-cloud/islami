import 'package:flutter/material.dart';
import 'package:islami/provider/most_recent_provider.dart';
import 'package:islami/ui/home/home_screen.dart';
import 'package:islami/ui/home/tabs/quran/sura_det/sura_detals.dart';
import 'package:islami/ui/home/tabs/quran/sura_det1/sura_detals1.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/app_theme.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(ChangeNotifierProvider(
      create: (context) => MostRecentProvider(),
      child: MyApp()));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.homeRouteName,
      routes: {
        AppRoutes.homeRouteName : (context) =>  HomeScreen() ,
        AppRoutes.suraDetails : (context) =>  SuraDetails() ,
        AppRoutes.suraDetails1 : (context) =>  SuraDetails1() ,

      },
      darkTheme: appTheme.DarkTheme ,
      themeMode: ThemeMode.dark,
    );
  }
}
