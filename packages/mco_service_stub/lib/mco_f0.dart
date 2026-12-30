import 'package:flutter/material.dart';

abstract class McoF0 extends ChangeNotifier {
  Future<void> a();
  List<McoF1> b(String a, double b, int c, DateTime d);
  bool get c;
  void d(bool a);
  String get e;
  Color get f;
  Widget g(double a);
  int get h;
  bool get i;
}

abstract class McoF1 {
  String get a;
  String get b;
  double get c;
  double get d;
  DateTime get e;
  Widget f(DateTime a);
  List<(String, String)> g(BuildContext a);
  double? get h => null;
}
