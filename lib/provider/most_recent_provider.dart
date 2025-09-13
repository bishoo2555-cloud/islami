import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/shared_prfs.dart';

class MostRecentProvider extends ChangeNotifier{
  List<int> mostRecentList= [];
  void readMostRecentList()async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostrecentAsString = prefs.getStringList(SharedprefKeys.mostRecentKey)??[];
   mostRecentList = mostrecentAsString.map((element) => int.parse(element),).toList();
   notifyListeners();
  }
}