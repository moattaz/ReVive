import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ShapPalette {
  final Color risk, riskBg, riskFg, protect, protectBg, protectFg, track, riskIconBg, protectIconBg;
  const ShapPalette({
    required this.risk,
    required this.riskBg,
    required this.riskFg,
    required this.protect,
    required this.protectBg,
    required this.protectFg,
    required this.track,
    required this.riskIconBg,
    required this.protectIconBg,
  });

  static ShapPalette of(BuildContext context) {
    if (context.isDark) {
      return const ShapPalette(
        risk: Color(0xFFFF8A8A),
        riskBg: Color(0x26FF8A8A),
        riskFg: Color(0xFFFF8A8A),
        protect: Color(0xFFB8C7E8),
        protectBg: Color(0xFF203A72),
        protectFg: Color(0xFFFDF1CC),
        track: Color(0xFF203A72),
        riskIconBg: Color(0x26FF8A8A),
        protectIconBg: Color(0xFF203A72),
      );
    }
    return const ShapPalette(
      risk: Color(0xFFBA1A1A),
      riskBg: Color(0xFFFFDAD6),
      riskFg: Color(0xFF93000A),
      protect: Color(0xFF455D97),
      protectBg: Color(0xFFA5BDFE),
      protectFg: Color(0xFF324B84),
      track: Color(0xFFE3E2DF),
      riskIconBg: Color(0xFFFFDAD6),
      protectIconBg: Color(0xFFDAE2FF),
    );
  }
}