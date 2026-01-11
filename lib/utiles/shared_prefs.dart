import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  static const String mostRecentKey = "most_recent";
}

void saveLastSuraIndex (int newSuraIndex) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  List<String> mostRecentList  = prefs.getStringList(SharedPrefs.mostRecentKey) ?? [];
  if(mostRecentList.contains("$newSuraIndex")){
      mostRecentList.remove("$newSuraIndex");
  }
  mostRecentList.insert(0,"$newSuraIndex");
  if(mostRecentList.length>5){
    mostRecentList.removeLast();
  }
  await prefs.setStringList(SharedPrefs.mostRecentKey, mostRecentList);
}



