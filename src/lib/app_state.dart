import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _npsLastAsked = prefs.containsKey('ff_npsLastAsked')
          ? DateTime.fromMillisecondsSinceEpoch(
              prefs.getInt('ff_npsLastAsked')!)
          : _npsLastAsked;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  DateTime? _npsLastAsked;
  DateTime? get npsLastAsked => _npsLastAsked;
  set npsLastAsked(DateTime? value) {
    _npsLastAsked = value;
    value != null
        ? prefs.setInt('ff_npsLastAsked', value.millisecondsSinceEpoch)
        : prefs.remove('ff_npsLastAsked');
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
