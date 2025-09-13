import 'package:flutter/material.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/assets_route.dart';
import 'package:islami/utils/text_style.dart';
class Sebha extends StatefulWidget {
   Sebha({
    super.key});

  @override
  State<Sebha> createState() => _SebhaState();
}

class _SebhaState extends State<Sebha> {
  double rotation = 0 ;
  int number  = 0;
  int index = 0 ;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width ;
    var height = MediaQuery.of(context).size.height ;
    List<String> tasbeh = [
      'سبحان الله' ,
      'الحمدلله' ,
      'الله اكبر'
    ];
    return Column(
      children: [
        Padding(
          padding:  EdgeInsets.symmetric(vertical: height*.04 ),
          child: Text('سَبِّحِ اسْمَ رَبِّكَ الأعلى ' ,
          style: AppStyles.bold36white,),
        ),
        Expanded(child:
        InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            rotation = rotation + 10.5 ;
            if(number == 33){
              rotation = 10 ;
              number = 1 ;
              index = (index + 1) % tasbeh.length ;
            }
            else{
            number++;}
            setState(() {

            });
          },
          child: Stack(
            alignment: AlignmentGeometry.center,
            children: [
              AnimatedRotation(
                  turns: rotation / 360 ,
                  duration: Duration(microseconds: 300),
                  child: Image.asset(AppAssets.sebha)),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: height*.1,) ,

                  Text(tasbeh[index] ,
                  style: AppStyles.bold36white,),
                  SizedBox(height: height*.05,) ,
                  Text('${number}' ,
                      style: AppStyles.bold36white
                  )
                ],
              )
            ],
          ),
        )),
        SizedBox(height:height*.07 ,)
      ],
    );
  }
}
