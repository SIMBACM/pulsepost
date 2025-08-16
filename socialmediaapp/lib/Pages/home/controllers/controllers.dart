import 'dart:async';

import 'package:flutter/material.dart';
import 'package:socialmediaapp/utils/local_storage/shared_preferences.dart';

class Homeprovider extends ChangeNotifier {

  //  variables


  double slidevalue = 0;
  final List<String> labels = ["Instagram", "Facebook", "WhatsApp", "YouTube"];
  Map<String, bool> followedStatus = {};
  final ValueNotifier<int> confirmedCount = ValueNotifier<int>(0);
  final int totalActions = 4;
  int carousalindex = 0;
  int footerCarousalIndex = 0;
  String selectedcity = 'Palakkad';

  String last_known_address = '';



// Update the image in banner

  void updatecarousal(int index) {
    carousalindex = index;
    notifyListeners();
  }
// Update the image in footer banner
  void updatefootercrousel(int index) {
    footerCarousalIndex = index;
    notifyListeners();
  }
// Greeting message according to time
  String greetingmessage() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return 'Good Morning';
    } else if (hour >= 12 && hour < 17) {
      return 'Good Afternoon';
    } else if (hour >= 17 && hour < 21) {
      return 'Good Evening';
    } else {
      return 'Good Night';
    }
  }

  Future<void> loadSlideValue() async {
    double? savedValue = await AppPreferences.getDouble("slide_value");
    if (savedValue != null) {
      slidevalue = savedValue;
    }
    notifyListeners();
  }

  void incrementslider() async {
    slidevalue += 1;
    await AppPreferences.saveDouble("slide_value", slidevalue);

    confirmedCount.value += 1;
    await AppPreferences.saveInt("confirmed_count", confirmedCount.value);

    notifyListeners();
  }

  Future<void> loadConfirmedCount() async {
    final savedCount = await AppPreferences.getInt("confirmed_count") ?? 0;
    confirmedCount.value = savedCount;
  }

  Future<void> incrementConfirmedCount() async {
    confirmedCount.value += 1;
    await AppPreferences.saveInt("confirmed_count", confirmedCount.value);
  }
}
