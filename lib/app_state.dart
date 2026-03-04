import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  /// For knowing what "screen" the user is on or what right panel is active at
  /// the time
  String _pageState = 'type_upi';
  String get pageState => _pageState;
  set pageState(String value) {
    _pageState = value;
  }
}
