import 'package:flutter/material.dart';
import 'package:islami/utils/text_style.dart';

import '../../../../../utils/app_colors.dart';
class SuraContent1 extends StatelessWidget {
  String content ;
   SuraContent1({
    required this.content,
    super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height ;
    var width = MediaQuery.of(context).size.width ;
    return Text(content,
      style: AppStyles.bold20primary,
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.center,
    );
  }
}
