import 'package:flutter/material.dart';

@immutable
class CustomColors extends ThemeExtension<CustomColors> {
  const CustomColors({
    required this.softBlue,
    required this.softPurple,
    required this.cardSurface,
    required this.divider,
  });

  final Color softBlue;
  final Color softPurple;
  final Color cardSurface;
  final Color divider;

  static const CustomColors light = CustomColors(
    softBlue: Color(0xFF2B8BEA),
    softPurple: Color(0xFF8246FF),
    cardSurface: Color(0xFFFFFFFF),
    divider: Color(0xFFE0E5F3),
  );

  static const CustomColors dark = CustomColors(
    softBlue: Color(0xFF5AC8FA),
    softPurple: Color(0xFFB28CFF),
    cardSurface: Color(0xFF1F1F2A),
    divider: Color(0xFF3A3F58),
  );

  @override
  CustomColors copyWith({
    Color? softBlue,
    Color? softPurple,
    Color? cardSurface,
    Color? divider,
  }) {
    return CustomColors(
      softBlue: softBlue ?? this.softBlue,
      softPurple: softPurple ?? this.softPurple,
      cardSurface: cardSurface ?? this.cardSurface,
      divider: divider ?? this.divider,
    );
  }

  @override
  CustomColors lerp(ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) return this;
    return CustomColors(
      softBlue: Color.lerp(softBlue, other.softBlue, t)!,
      softPurple: Color.lerp(softPurple, other.softPurple, t)!,
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
    );
  }
}
