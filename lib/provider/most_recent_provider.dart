import 'package:flutter/material.dart';
import 'package:islami/utiles/shared_prefs.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MostRecentProvider extends ChangeNotifier {
    List<int> mostRecentList=[];
    void getLastSuraIndex () async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentIndeciesAsString = prefs.getStringList(SharedPrefs.mostRecentKey)??[];
    List<int> mostRecentIndeciesAsInt = mostRecentIndeciesAsString.map((x)=>int.parse(x)).toList();
     notifyListeners();
    //return mostRecentIndeciesAsInt;//.reversed.toList();
   
}


} 