import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/provider/most_recent_provider.dart';
import 'package:islami/ui/home/tabs/quran/quran_resouces/quran_res.dart';
import 'package:islami/ui/home/tabs/quran/sura_det/sura_content.dart';
import 'package:islami/ui/home/tabs/quran/sura_det1/sura_content1.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/assets_route.dart';
import 'package:islami/utils/text_style.dart';
import 'package:provider/provider.dart';

import '../../../../../utils/app_routes.dart';
import '../sura_det/sura_detals.dart';

class SuraDetails1 extends StatefulWidget {
   SuraDetails1({super.key});

  @override
  State<SuraDetails1> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails1> {
  String suraverses = '';
  late MostRecentProvider mostRecentProvider;
  void dispose(){
    mostRecentProvider.readMostRecentList();
  }
  @override
  Widget build(BuildContext context) {
    mostRecentProvider = Provider.of<MostRecentProvider>(context);
    var height = MediaQuery.of(context).size.height ;
    var width = MediaQuery.of(context).size.width ;
    int index = ModalRoute.of(context)!.settings.arguments as int;
    if(suraverses.isEmpty)
    loadSuraFolder(index);
    return  Scaffold(
      appBar: AppBar(centerTitle: true ,
        title: Text(QuranRes.englishQuranSurahs[index] ,
        style: AppStyles.bold20primary,) ,
          actions: [
            IconButton(
                onPressed: (){
                  Navigator.pushReplacement(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation1, animation2) => SuraDetails(),
                      transitionDuration: Duration.zero, // ✅ مفيش انميشن
                      reverseTransitionDuration: Duration.zero,
                      settings: RouteSettings(arguments: index),
                    ),
                  );
            },
                icon: Icon(Icons.list ,color: AppColors.primaryColor,))

          ]
      ),
      body: Container(
        color: AppColors.black,
        child: Stack(
          children: [
            Image.asset(AppAssets.detailsBg ,
              fit: BoxFit.fill,width: double.infinity,
              height: double.infinity,
            ),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 10 , vertical: height*.02),
              child: Column(
                children: [
                  Center(child:
                  Text(QuranRes.arabicQuranSuras[index] , style: AppStyles.bold24primary,)),
                  SizedBox(height: height*.08,),
                  Expanded(child: SingleChildScrollView(child: SuraContent1( content: suraverses))),
                  SizedBox(height: height*.12,),

                ],
              ),
            )

          ],
        ),
      ),
    );
  }

  Future<void> loadSuraFolder(int index) async {
    String fileContent =  await rootBundle.loadString('assets/Suras/${index+1}.txt');
    List<String> suraContent = fileContent.split('\n');
    for(int i = 0 ; i < suraContent.length ; i++){
      suraContent[i] += '[${i+1}] ';
    }
    suraverses =  suraContent.join();
    ;
    setState(() {

    });
  }
}