import 'package:flutter/material.dart';

class McoT0 extends ThemeExtension<McoT0> {
  const McoT0({this.a});
  final Color? a;

  @override
  McoT0 copyWith({Color? a}) => McoT0(a: a ?? this.a);

  @override
  McoT0 lerp(McoT0? other, double t) =>
      other == null ? this : McoT0(a: Color.lerp(a, other.a, t));
}
