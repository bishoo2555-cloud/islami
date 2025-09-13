import 'package:flutter/cupertino.dart';
import 'package:islami/ui/home/tabs/quran/quran_resouces/quran_res.dart';
import 'package:islami/utils/assets_route.dart';
import 'package:islami/utils/text_style.dart';

class SuraItem extends StatelessWidget {
  final int index ;
  const SuraItem({
    required this.index,
    super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height ;
    var width = MediaQuery.of(context).size.width ;

    return Row(
      children: [
        Stack(
          alignment: AlignmentGeometry.center,
          children: [
            Image.asset(AppAssets.suraNumStyle) ,
            Text('${index+1}' ,
            style: AppStyles.bold14white,)
          ],
        ),
        SizedBox(width: width*.04,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(QuranRes.englishQuranSurahs[index],
              style: AppStyles.bold20white,
            ),
            Text('${QuranRes.versesNumList[index]} verses',
              style: AppStyles.bold14white,
            ),


          ],
        ),
        Spacer(),
        Text(QuranRes.arabicQuranSuras[index],
        style: AppStyles.bold20white,)
      ],
    );
  }
}
