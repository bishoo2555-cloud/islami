import 'package:flutter/material.dart';
import 'package:islami/ui/home/tabs/hadeth/hadeth_item.dart';
import 'package:islami/utils/assets_route.dart';
import 'package:carousel_slider/carousel_slider.dart';
class Hadeth extends StatelessWidget {
  const Hadeth({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width ;
    var height = MediaQuery.of(context).size.height ;
    return CarouselSlider(
      options: CarouselOptions(height: height*.66),
      items: List.generate(50, (index) => index+1,).map((index) {
        return HadethItem(index: index,);
      }).toList(),
    );
  }
}
