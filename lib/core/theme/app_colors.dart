import 'package:flutter/material.dart';

/// Chatok palette: canopy green, river teal, harvest amber and warm paper.
abstract final class AppColors {
  static const canopy = Color(0xFF166534);
  static const canopyDeep = Color(0xFF0B3D1F);
  static const canopySoft = Color(0xFFDCFCE7);
  static const leaf = Color(0xFF22C55E);

  static const mist = Color(0xFFF4F6F0);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceAlt = Color(0xFFF9FBF6);

  static const ink = Color(0xFF14211A);
  static const inkMuted = Color(0xFF61706A);
  static const inkFaint = Color(0xFF93A099);

  static const line = Color(0xFFE2E8DE);
  static const lineSoft = Color(0xFFEDF1E9);

  static const water = Color(0xFF0E7490);
  static const waterSoft = Color(0xFFCFFAFE);
  static const sky = Color(0xFF38BDF8);

  static const sun = Color(0xFFF59E0B);
  static const sunSoft = Color(0xFFFEF3C7);
  static const soil = Color(0xFF9A6A4F);
  static const soilSoft = Color(0xFFF4E7DE);

  static const danger = Color(0xFFDC2626);
  static const dangerSoft = Color(0xFFFEE2E2);
  static const success = Color(0xFF16A34A);
  static const successSoft = Color(0xFFDCFCE7);
  static const warning = Color(0xFFD97706);
  static const warningSoft = Color(0xFFFEF3C7);
  static const info = Color(0xFF0369A1);
  static const infoSoft = Color(0xFFE0F2FE);

  static const canopyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1F8A4C), Color(0xFF0B4D2A)],
  );

  static const heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF14532D), Color(0xFF166534), Color(0xFF0F766E)],
  );

  static const skyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE0F2FE), Color(0xFFF0FDF4)],
  );

  static const paperGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF8FAF4), Color(0xFFF1F5EC)],
  );
}
