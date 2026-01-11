import 'package:flutter/material.dart';
import 'package:islami/utiles/shared_prefs.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MostRecentProvider extends ChangeNotifier {
  List<int> mostRecentList = [];

  Future<void> getLastSuraIndex() async {
    final SharedPreferences prefs =
        await SharedPreferences.getInstance();

    List<String> mostRecentIndeciesAsString =
        prefs.getStringList(SharedPrefs.mostRecentKey) ?? [];

    mostRecentList = mostRecentIndeciesAsString
        .map((x) => int.parse(x))
        .toList()
        
        .toList(); // optional: newest first

    notifyListeners();
  }
}
