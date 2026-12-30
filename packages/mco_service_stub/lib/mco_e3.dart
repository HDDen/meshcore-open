import 'dart:typed_data';

class McoE3 {
  const McoE3({required this.a, required this.b, this.c, this.d, this.e, this.f, this.g, this.h});
  final Object? Function() a;
  final List<McoE4> Function(int, int, int?) b;
  final List<(String, String)> Function()? c;
  final Future<bool> Function(String)? d;
  final Future<bool> Function()? e;
  final List<({List<int> a, String b, int c})> Function()? f, g;
  final void Function() Function(void Function())? h;
}

class McoE8<T> {
  const McoE8(this.a, this.b, this.c);
  final String a, b;
  final T c;
}

Future<Map<String, List<McoE8<T>>>?> mcoE9<T>(Iterable<String> p0,
    Future<List<McoE8<T>>> Function(String) p1, bool Function() p2) async => null;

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
