import 'package:flutter/cupertino.dart';
import 'package:islami/provider/most_recent_provider.dart';
import 'package:islami/ui/home/tabs/quran/quran_resouces/quran_res.dart';
import 'package:islami/utils/shared_prfs.dart';
import 'package:provider/provider.dart';

import '../../../../../utils/app_colors.dart';
import '../../../../../utils/assets_route.dart';
import '../../../../../utils/text_style.dart';

class MostRecent extends StatefulWidget {
   MostRecent({super.key});

  @override
  State<MostRecent> createState() => _MostRecentState();
}

class _MostRecentState extends State<MostRecent> {
  late MostRecentProvider mostRecentProvider ;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mostRecentProvider.readMostRecentList();
    },);
  }
  // Future<void> getMostRecentList() async {
  //   mostRecentList = await readMostRecentList();
  //   setState(() {
  //
  //   });


  @override
  Widget build(BuildContext context) {
    mostRecentProvider = Provider.of<MostRecentProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Visibility(
      visible: mostRecentProvider.mostRecentList.isNotEmpty,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Most Recently ' ,
            style: AppStyles.bold16white,) ,
          SizedBox(height: height*.01,),
          SizedBox(
            height: height*.16,
            child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal:width* .04 ),
                    decoration: BoxDecoration(
                        color:AppColors.primaryColor,
                        borderRadius: BorderRadius.all(Radius.circular(20))
                    ),
                    width: width*.658,
                    height: height*.16,
                    child: Row(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(QuranRes.englishQuranSurahs[mostRecentProvider.mostRecentList[index]],
                              style: AppStyles.bold24black,
                            ) ,
                            Text(QuranRes.arabicQuranSuras[mostRecentProvider.mostRecentList[index]] ,
                              style: AppStyles.bold24black,
                            ),
                            SizedBox(height: 8,),
                            Text('${QuranRes.versesNumList[mostRecentProvider.mostRecentList[index]]} verses',
                              style: AppStyles.bold14black,
                            )
                          ],
                        ) ,
                        Expanded(child: Image.asset(AppAssets.recentlyPhoto))
                      ],
                    ),
                  ) ;
                },
                separatorBuilder: (context, index) =>  SizedBox(width: width*.03,),
                itemCount: mostRecentProvider.mostRecentList.length
            ),
          ) ,
          SizedBox(height: height*.01,),
        ],
      ),
    );
  }
}
