import 'dart:typed_data';

class McoE3 {
  const McoE3({required this.a, required this.b});
  final Object? Function() a;
  final List<McoE4> Function(int, int, int?) b;
}

class McoE4 {
  const McoE4({required this.a, required this.b, required this.c, required this.d});
  final String a, b;
  final Uint8List? Function(Uint8List) c;
  final Future<int> Function(Uint8List, Uint8List, McoE5, bool Function()) d;
}

class McoE5 {
  const McoE5(this.a, this.b, this.c);
  final DateTime a;
  final double b;
  final String c;
}

void Function() mcoE7(McoE3 value) => () {};
