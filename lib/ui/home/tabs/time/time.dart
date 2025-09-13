import 'package:flutter/material.dart';
import 'package:islami/ui/home/tabs/time/azkar_details/azkar_details.dart';
import 'package:islami/utils/assets_route.dart';
import 'package:islami/utils/text_style.dart';

import '../../../../utils/app_colors.dart';
class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  final PageController _pageController = PageController(viewportFraction: 0.32);
  double _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page ?? 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    List<String> prayers = ["Fajr", "Dhuhr", "Asr", "Maghrib", "Isha"];
    List<String> times = ["04:01", "01:01", "04:38", "07:57", "09:30"];
    List<String> timeM = ["AM", "PM", "PM", "PM", "PM"];

    return Container(
      margin: EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          spacing: height*.02,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: height * .32,
              width: width * .90,
              decoration: BoxDecoration(
                color: AppColors.brown2,
                borderRadius: BorderRadius.circular(40),
                image: DecorationImage(
                  image: AssetImage(AppAssets.styleInTime),
                  fit: BoxFit.fill,
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                        vertical: height * .01, horizontal: width * .05),
                    child: Row(
                      children: [
                        Text('16 jul , \n 2024', style: AppStyles.bold16white),
                        Expanded(
                          flex: 2,
                          child: Center(
                            child: Text(
                              'Pray Time \n Tuesday',
                              style: AppStyles.bold20black,
                            ),
                          ),
                        ),
                        Text('9 Muh , \n 1449', style: AppStyles.bold16white),
                      ],
                    ),
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: prayers.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        double scale = (index == _currentPage.round()) ? 1.2 : 1.0;
                        return Transform.scale(
                          scale: scale,
                          child: Container(
                            margin: EdgeInsets.symmetric(horizontal: 8, vertical: 28),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  AppColors.black,
                                  AppColors.transparnts,
                                ],
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(prayers[index], style: AppStyles.bold16white),
                                Text(times[index], style: AppStyles.bold32white),
                                Text(timeM[index], style: AppStyles.bold16white),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: height*.02),
                    child: Text('Next Pray - 02:32',
                    style: AppStyles.bold16black,
                    ),
                  ) ,
        
                ],
              ),
            ),
            Text('Azkar' ,
            style: AppStyles.bold20white,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Azkar(azkarAsset: AppAssets.evnAzkar, azkarName: 'Evening Azkar'),
                Azkar(azkarAsset: AppAssets.mrnazkar, azkarName: 'Morning Azkar'),
              ],
            )
          ],
        ),
      ),
    );
  }
}
