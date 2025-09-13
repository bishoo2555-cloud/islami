import 'package:flutter/material.dart';
import 'package:islami/ui/home/tabs/radio/radio_reusable/btn.dart';
import 'package:islami/ui/home/tabs/radio/radio_reusable/radio_and_reciters_list.dart';
import 'package:islami/utils/app_colors.dart';
import 'package:islami/utils/assets_route.dart';
import 'package:islami/utils/text_style.dart';

class RadioTab extends StatefulWidget {
  RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  Color rColor = AppColors.primaryColor;
  Color ricColor = AppColors.semiblack;

  List<String> radionames = [
    'Radio Ibrahim Al-Akdar',
    'Radio Al-Qaria Yassen',
    'Radio Ahmed Al-trabulsi',
    'Radio Addokali Mohammad Alalim',
  ];
  List<String> recitersnames = [
    'Ibrahim Al-Akdar',
    'Akram Alalaqmi',
    'Majed Al-Enezi',
    'Malik shaibat Alhamed',
  ];
  List<String> playBtn = [];
  List<String> volumeBtn = [];


  @override
  void initState() {
    super.initState();
    playBtn = List.filled(4, AppAssets.playBtn);
    volumeBtn = List.filled(radionames.length, AppAssets.volume);
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
              color: AppColors.semiblack,
              borderRadius: BorderRadius.circular(12)),
          width: width * .90,
          height: height * 0.04,
          child: Row(
            children: [
              RadioBtn(
                radioName: 'Radio',
                rColor: rColor,
                onTap: () {
                  onSelected("radio");
                },
              ),
              RadioBtn(
                radioName: 'Reciters',
                rColor: ricColor,
                onTap: () {
                  onSelected("reciters");
                },
              ),
            ],
          ),
        ),
        rColor == AppColors.primaryColor
            ? RadioContent(
          names: radionames,
          playBtn: playBtn,
          volumeBtn: volumeBtn,
          onPlay: onPlayedBtn,
          onVolume: onVolumeBtn,
        )
            : RadioContent(
          names: recitersnames,
          playBtn: playBtn,
          volumeBtn: volumeBtn,
          onPlay: onPlayedBtn,
          onVolume: onVolumeBtn,
        ),
      ],
    );
  }

  void onPlayedBtn(int index) {
    setState(() {
      if (playBtn[index] == AppAssets.playBtn) {
        playBtn = List.filled(radionames.length, AppAssets.playBtn);
        playBtn[index] = AppAssets.Pause;
      } else {
        playBtn[index] = AppAssets.playBtn;
      }
    });
  }
  void onVolumeBtn(int index) {
    setState(() {
      if (volumeBtn[index] == AppAssets.volume) {
        volumeBtn[index] = AppAssets.muted;
      } else {
        volumeBtn[index] = AppAssets.volume;
      }
    });
  }
  void onSelected(String selected) {
    if (selected == "radio") {
      setState(() {
        rColor = AppColors.primaryColor;
        ricColor = AppColors.semiblack;
      });
    } else if (selected == "reciters") {
      setState(() {
        ricColor = AppColors.primaryColor;
        rColor = AppColors.semiblack;
      });
    }
  }
}
