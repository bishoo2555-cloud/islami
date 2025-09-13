import 'package:flutter/material.dart';
import 'package:islami/ui/home/tabs/hadeth/hadeth.dart';
import 'package:islami/ui/home/tabs/quran/quran.dart';
import 'package:islami/ui/home/tabs/radio/radio.dart';
import 'package:islami/ui/home/tabs/sebha/sebha.dart';
import 'package:islami/ui/home/tabs/time/time.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/assets_route.dart';

class HomeScreen extends StatefulWidget {

   HomeScreen({
    super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedindex = 0 ;
List<String> backGroundImages = [
  AppAssets.quranBg ,
  AppAssets.hadethBg ,
  AppAssets.sebhaBg ,
  AppAssets.radioBg ,
  AppAssets.prayBg ,

];
List<Widget> tabs = [
  Quran(),
  Hadeth(),
  Sebha(),
  RadioTab(),
  TimeTab()
];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height ;
    var width = MediaQuery.of(context).size.width ;
    return Stack(
      children: [
        Image.asset( backGroundImages[selectedindex] ,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Scaffold(
          bottomNavigationBar: Theme(
            data: Theme.of(context).copyWith(canvasColor: AppColors.primaryColor) ,
            child: BottomNavigationBar(
              currentIndex: selectedindex,
                onTap: (index){
                selectedindex = index ;
                setState(() {

                });
                },
              // type: BottomNavigationBarType.fixed,
              //   backgroundColor: AppColors.primaryColor,
                items: [
                  BottomNavigationBarItem(

                      label: 'Quran' ,
                      icon: buildContainerOnSelectedBottomNavItem(index: 0, iconName: AppAssets.icoquran)
                  ),
                  BottomNavigationBarItem(
                      label: 'Hadeth' ,
                      icon: buildContainerOnSelectedBottomNavItem(index: 1, iconName: AppAssets.icoPage)
                  ),
                  BottomNavigationBarItem(
                      label: 'Sebha' ,
                      icon: buildContainerOnSelectedBottomNavItem(index: 2, iconName: AppAssets.sebhaico)
                  ),
                  BottomNavigationBarItem(
                      label: 'Radio' ,
                      icon: buildContainerOnSelectedBottomNavItem(index: 3, iconName: AppAssets.radio)
                  ),
                  BottomNavigationBarItem(
                      label: 'Pray Time' ,
                      icon: buildContainerOnSelectedBottomNavItem(index: 4, iconName: AppAssets.prayTime)
                  ),
                ]
            ),
          ) ,
          body: Container(
            margin: EdgeInsets.only(top: height*.03),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(AppAssets.logo ,
                  height: height*0.15,
                  width: width*0.69,
                ),
                Expanded(child: tabs[selectedindex])
              ],
            ),
          ),
        )
      ],
    );
  }
  Widget buildContainerOnSelectedBottomNavItem ({ required int index , required String iconName}){
    return selectedindex == index ?
      Container(
        padding: const EdgeInsets.symmetric(vertical: 6 , horizontal: 20),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(66),
            color: AppColors.halfblack
        ),
        child: ImageIcon(AssetImage(iconName)))
    :
    ImageIcon(AssetImage(iconName))
    ;
  }
}
