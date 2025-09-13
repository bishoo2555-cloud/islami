import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/ui/home/tabs/quran/quran_resouces/quran_res.dart';
import 'package:islami/ui/home/tabs/quran/sura_det/sura_content.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/assets_route.dart';
import 'package:islami/utils/text_style.dart';

import '../sura_det1/sura_detals1.dart';

class SuraDetails extends StatefulWidget {
   SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  List<String> verses = [];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height ;
    var width = MediaQuery.of(context).size.width ;
    int index = ModalRoute.of(context)!.settings.arguments as int;
    if(verses.isEmpty)
    loadSuraFolder(index);
    return  Scaffold(
      appBar: AppBar(centerTitle: true ,
        title: Text(QuranRes.englishQuranSurahs[index] ,
        style: AppStyles.bold20primary,) ,
        actions: [
          IconButton(onPressed: () {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation1, animation2) => SuraDetails1(),
                transitionDuration: Duration.zero, // ✅ مفيش انميشن
                reverseTransitionDuration: Duration.zero,
                settings: RouteSettings(arguments: index),
              ),
            );
          },
              icon: Icon(Icons.linear_scale ,color: AppColors.primaryColor,))

        ],
      ),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
              height: double.infinity,
              color: AppColors.black,
              child: Image.asset(AppAssets.detailsBg , fit: BoxFit.fill,)) ,
          verses.isEmpty ?
              Center(child: CircularProgressIndicator(color: AppColors.primaryColor,))
              :
          Padding(
            padding: EdgeInsets.symmetric(
              vertical:  height*0.02
            ),
            child: Column(
              children: [
                Text(QuranRes.arabicQuranSuras[index] , style: AppStyles.bold24primary,),
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.only(top: height*0.05 ,),
                      itemBuilder: (context, index) {
                        return SuraContent(content: verses[index] , index: index,);
                      },
                      separatorBuilder: (context, index) => SizedBox(height: height*.02,),
                      itemCount: verses.length
                  ),
                ),
                SizedBox(height:  height*.13,)
              ],
            ),
          )
        ],
      ),
    );
  }

  Future<void> loadSuraFolder(int index) async {
    String fileContent =  await rootBundle.loadString('assets/Suras/${index+1}.txt');
    List<String> suraContent = fileContent.split('\n');
    verses = suraContent ;
    setState(() {

    });
  }
}
