import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary palette
  static const Color primary = Color(0xFF0A4D68);
  static const Color primaryDark = Color(0xFF073A50);
  static const Color primaryLight = Color(0xFF0D6080);
  static const Color primarySurface = Color(0xFFE6F2F7);

  // Secondary
  static const Color secondary = Color(0xFF088395);
  static const Color secondarySurface = Color(0xFFE4F4F6);

  // Accent
  static const Color accent = Color(0xFF05BFDB);
  static const Color accentSurface = Color(0xFFE0F9FD);

  // Neutrals
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF6F8FA);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textBody = Color(0xFF334155);
  static const Color textMuted = Color(0xFF64748B);
  static const Color divider = Color(0xFFE2E8F0);

  // Semantic
  static const Color success = Color(0xFF16A34A);
  static const Color successSurface = Color(0xFFDCFCE7);
  static const Color warning = Color(0xFFD97706);
  static const Color warningSurface = Color(0xFFFEF3C7);
  static const Color error = Color(0xFFDC2626);
  static const Color errorSurface = Color(0xFFFEE2E2);

  // Brand extras
  static const Color whatsapp = Color(0xFF25D366);
  static const Color whatsappDark = Color(0xFF128C7E);
  static const Color purple = Color(0xFF7C3AED);
  static const Color purpleSurface = Color(0xFFEDE9FE);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0A4D68), Color(0xFF088395)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF071E2C), Color(0xFF0A4D68), Color(0xFF088395)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF088395), Color(0xFF05BFDB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF15803D), Color(0xFF16A34A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient orangeGradient = LinearGradient(
    colors: [Color(0xFFB45309), Color(0xFFD97706)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Shadows
  static BoxShadow get cardShadow => BoxShadow(
        color: const Color(0xFF0A4D68).withValues(alpha: 0.10),
        blurRadius: 30,
        spreadRadius: 0,
        offset: const Offset(0, 12),
      );
  static BoxShadow get softShadow => BoxShadow(
        color: Colors.black.withValues(alpha: 0.06),
        blurRadius: 30,
        spreadRadius: 0,
        offset: const Offset(0, 12),
      );
  static BoxShadow get elevatedShadow => BoxShadow(
        color: const Color(0xFF0A4D68).withValues(alpha: 0.22),
        blurRadius: 30,
        spreadRadius: 0,
        offset: const Offset(0, 12),
      );
}
