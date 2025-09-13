import 'package:flutter/material.dart';

import '../../../../../utils/app_colors.dart';
import '../../../../../utils/assets_route.dart';
import '../../../../../utils/text_style.dart';

class RadioContent extends StatelessWidget {
  final List<String> names;
  final List<String> playBtn;
  final List<String> volumeBtn;
  final Function(int) onPlay;
  final Function(int) onVolume;
   RadioContent({
     required this.names,
     required this.playBtn,
     required this.volumeBtn,
     required this.onPlay,
     required this.onVolume,
     super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return   Expanded(
      child: ListView.separated(
        itemBuilder: (context, index) {
          bool isPlaying = playBtn[index] == AppAssets.Pause;

          return Container(
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            width: width * .90,
            height: height * .14,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Image.asset(
                  isPlaying
                      ? AppAssets.playing3
                      : AppAssets.moscue2,
                  fit: BoxFit.fill,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      names[index],
                      style: AppStyles.bold20black,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () => onPlay(index),
                          child: Image.asset(playBtn[index]),
                        ),
                        SizedBox(width: width * .02),
                        InkWell(
                            onTap:() => onVolume(index) ,
                            child: Image.asset(volumeBtn[index])),
                      ],
                    )
                  ],
                )
              ],
            ),
          );
        },
        separatorBuilder: (context, index) =>
            SizedBox(height: height * .01),
        itemCount: names.length,
      ),
    )
    ;
  }
}
