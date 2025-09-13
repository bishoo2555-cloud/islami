import 'package:flutter/material.dart';
import 'package:islami/ui/home/tabs/quran/quran_resouces/quran_res.dart';
import 'package:islami/ui/home/tabs/quran/sura_titem.dart';
import 'package:islami/ui/home/tabs/quran/widget/most_recent.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/app_routes.dart';
import 'package:islami/utils/assets_route.dart';
import 'package:islami/utils/text_style.dart';

import '../../../../utils/shared_prfs.dart';
class Quran extends StatefulWidget {
   Quran({super.key});

  @override
  State<Quran> createState() => _QuranState();
}

class _QuranState extends State<Quran> {
   List<int> filterList = List.generate(114, (index) => index ,);

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: width*0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            style: AppStyles.bold16white,
            onChanged:(newText) {
              searchByNewtext(newText);
              } ,
            cursorColor: AppColors.primaryColor,
            decoration: InputDecoration(
              enabledBorder:  buildBorder() ,
              focusedBorder:  buildBorder() ,
              prefixIcon: Image.asset(AppAssets.suraSearchIcono),
              hintText: 'Sura Name',
              hintStyle: AppStyles.bold16white,
              )
            ) ,
          SizedBox(height:  height*0.02,) ,
          MostRecent(),
          Text('Sura List ' ,
            style: AppStyles.bold16white,) ,
          Expanded(
              child: ListView.separated(
                padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    SaveLastSuraIndex(filterList[index]);
                    Navigator.of(context).pushNamed(AppRoutes.suraDetails1,
                      arguments: filterList[index]
                    );
                  },
                    child: SuraItem(index: filterList[index],));
              },
              separatorBuilder: (context, index) => Divider(
                color: AppColors.white,
                indent:  width*.10,
                endIndent: width*.10,
              ),
              itemCount: filterList.length
          )
          )

        ],
      ),
    );
  }

  OutlineInputBorder buildBorder (){
    return OutlineInputBorder(
        borderSide: BorderSide(
          color: AppColors.primaryColor ,
          width: 2 ,
        ) ,
        borderRadius: BorderRadius.circular(16));
}

  void searchByNewtext(String newText) {
    List<int> searchResList = [];
    if(newText.isEmpty){
      filterList = List.generate(114, (index) => index);
    }
    else{
      for(int i = 0 ; i < QuranRes.englishQuranSurahs.length ; i++){
        if(QuranRes.englishQuranSurahs[i].toLowerCase().contains(newText.toLowerCase())){
          searchResList.add(i);
        }
        if(QuranRes.arabicQuranSuras[i].toLowerCase().contains(newText.toLowerCase())){
          searchResList.add(i);
        }
      }
      filterList = searchResList ;
    }
    setState(() {

    });
  }
}
