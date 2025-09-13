import 'package:shared_preferences/shared_preferences.dart';
class SharedprefKeys{
  static const String mostRecentKey = 'most recent';

}
void SaveLastSuraIndex(int newSuraIndex)async{
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  List<String> mostrecent = prefs.getStringList(SharedprefKeys.mostRecentKey) ?? [];
  if(mostrecent.contains('$newSuraIndex')){
    mostrecent.remove('$newSuraIndex');
    mostrecent.insert(0,'$newSuraIndex');
  }else{
    mostrecent.insert(0,'$newSuraIndex');
  }
  if (mostrecent.length > 3){
    mostrecent.removeLast();
  }
await prefs.setStringList(SharedprefKeys.mostRecentKey, mostrecent);
}


