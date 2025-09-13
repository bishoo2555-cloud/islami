import 'package:flutter/material.dart';

import '../../../../../utils/app_colors.dart';
import '../../../../../utils/text_style.dart';
class RadioBtn extends StatelessWidget {
  String radioName ;
  VoidCallback onTap ;
  Color rColor ;
   RadioBtn({
    this.rColor = AppColors.semiblack,
    required this.radioName,
     required this.onTap ,
    super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Container(
        width: width*.43,
        height: height*0.04,
        decoration: BoxDecoration(
            color: rColor,
            borderRadius: BorderRadius.circular(12)
        ),
        child: Center(
          child: Text( radioName ,
            style: AppStyles.bold16white,
          ),
        ),
      ),
    );
  }
}
