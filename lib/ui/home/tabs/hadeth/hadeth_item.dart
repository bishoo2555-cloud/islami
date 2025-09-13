import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/model/hadeth.dart';
import 'package:islami/utils/assets_route.dart';
import 'package:islami/utils/text_style.dart';

import '../../../../utils/app_colors.dart';
class HadethItem extends StatefulWidget {
  final int index;
   HadethItem({
    required this.index,
    super.key ,});

  @override
  State<HadethItem> createState() => _HadethItemState();
}

class _HadethItemState extends State<HadethItem> {
  Hadeth? hadeth ;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    LoadHadethfile();
  }
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width ;
    var height = MediaQuery.of(context).size.height ;


    return Container(
      padding: EdgeInsets.only(top: height*0.03 , bottom: height*0.06 , left: width*.05 , right: width*.05),
      width: width*.72,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.primaryColor,
        image: DecorationImage(image: AssetImage(AppAssets.hadethcard) , fit: BoxFit.fill ,)

      ),
      child: hadeth == null ?
          Center(child: CircularProgressIndicator(
            color: AppColors.black,
          ))
          :
      Column(
        children: [
          Text(hadeth?.title ?? '',
          style: AppStyles.bold20black
            ,),  SizedBox(height: height*.03,),
          Expanded(
            child: SingleChildScrollView(
              child: Text(hadeth?.content ?? '',
                  style: AppStyles.bold16black ,
                textDirection: TextDirection.rtl,
              
              ),
            ),
          )
        ],
      ),
    );
  }

  void LoadHadethfile()async{
    String fileContent = await rootBundle.loadString('assets/Hadeeth/h${widget.index}.txt');
    String title = fileContent.substring(0,fileContent.indexOf('\n'));
    String content = fileContent.substring(fileContent.indexOf('\n')+1);
      // List<String> hadethlines= fileContent.split('\n');
      // for(int i = 0 ; i < hadethlines.length ; i++){
    //   String title = hadethlines[0];
    //   hadethlines.removeAt(0);
    // }
    hadeth = Hadeth(title: title, content: content);
    setState(() {

    });
}
}
