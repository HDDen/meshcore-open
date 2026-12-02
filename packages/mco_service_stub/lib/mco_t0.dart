import 'package:flutter/material.dart';

class McoT0 extends ThemeExtension<McoT0> {
  const McoT0({this.a, this.b, this.c, this.d});
  final Color? a, d;
  final Color Function(double, int?)? b;
  final Color Function(int)? c;

  @override
  McoT0 copyWith({Color? a, Color Function(double, int?)? b, Color Function(int)? c, Color? d}) =>
      McoT0(a: a ?? this.a, b: b ?? this.b, c: c ?? this.c, d: d ?? this.d);

  @override
  McoT0 lerp(McoT0? other, double t) => other == null ? this : McoT0(
    a: Color.lerp(a, other.a, t), d: Color.lerp(d, other.d, t),
    b: t < 0.5 ? b : other.b, c: t < 0.5 ? c : other.c);
}
