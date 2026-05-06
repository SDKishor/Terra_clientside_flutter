import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

Future<Map<String, dynamic>> getAllPrefs() async {
  final prefs = await SharedPreferences.getInstance();
  final keys = prefs.getKeys();

  return {
    for (var key in keys) key: prefs.get(key)
  };
}

late Timer timer;

void startRepeatingTask() {
  timer = Timer.periodic(Duration(seconds: 10), (timer) {
    myFunction();
  });
}

void myFunction() async{

}