import 'package:flutter/material.dart';

class CounterProvider with ChangeNotifier {
  int _count = 1;

  int get count => _count;

  void increment() {
    _count++;
    notifyListeners(); // Notifies all listeners to rebuild
  }

  void setCount(int value) {
    _count = value;
    notifyListeners();
  }
}
