import 'package:flutter/material.dart';

import '../../../../../utils/app_colors.dart';
import '../../../../../utils/assets_route.dart';
import '../../../../../utils/text_style.dart';
class Azkar extends StatelessWidget {
  String azkarName ;
  String azkarAsset ;
   Azkar({
    required this.azkarAsset,
    required this.azkarName,
    super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      decoration: BoxDecoration(
          color: AppColors.black,
          borderRadius: BorderRadius.circular(20) ,
          border: Border.all(color: AppColors.primaryColor ,
              width: 2
          )
      ),
      width: width*.43,
      height: height*.27,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(azkarAsset),
          Text(azkarName ,
            style: AppStyles.bold20white,
          )
        ],
      ),
    );
  }
}
