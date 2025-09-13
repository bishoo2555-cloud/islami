import 'package:flutter/material.dart';
import 'package:islami/utils/text_style.dart';

import '../../../../../utils/app_colors.dart';
class SuraContent extends StatelessWidget {
  String content ;
  int index ;
   SuraContent({
     required this.index,
    required this.content,
    super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height ;
    var width = MediaQuery.of(context).size.width ;
    return Container(
      margin: EdgeInsets.symmetric(horizontal:  width*.08),
      padding: EdgeInsets.symmetric(vertical: height*.01),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15) ,
        border: Border.all(
          color: AppColors.primaryColor ,
          width: 1
        )
      ),
        child: Text('$content [${index+1}]' ,
          style: AppStyles.bold20primary,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
        )
    );
  }
}
