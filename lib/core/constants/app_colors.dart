import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF1565C0);
  static const Color primaryDark = Color(0xFF0D47A1);
  static const Color primaryLight = Color(0xFF1976D2);
  static const Color primarySurface = Color(0xFFE3F0FD);
  static const Color secondary = Color(0xFF0288D1);
  static const Color accent = Color(0xFF00ACC1);
  static const Color accentSurface = Color(0xFFE0F7FA);
  static const Color background = Color(0xFFF4F8FD);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF0D1B2A);
  static const Color textBody = Color(0xFF3D5166);
  static const Color textMuted = Color(0xFF8FA3B8);
  static const Color divider = Color(0xFFE4EDF6);
  static const Color success = Color(0xFF2E7D32);
  static const Color successSurface = Color(0xFFE8F5E9);
  static const Color warning = Color(0xFFE65100);
  static const Color warningSurface = Color(0xFFFFF3E0);
  static const Color error = Color(0xFFC62828);
  static const Color errorSurface = Color(0xFFFFEBEE);
  static const Color whatsapp = Color(0xFF25D366);
  static const Color whatsappDark = Color(0xFF128C7E);
  static const Color purple = Color(0xFF6A1B9A);
  static const Color purpleSurface = Color(0xFFF3E5F5);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1565C0), Color(0xFF0288D1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF0D2137), Color(0xFF1565C0), Color(0xFF0288D1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF00838F), Color(0xFF00ACC1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient successGradient = LinearGradient(
    colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient orangeGradient = LinearGradient(
    colors: [Color(0xFFBF360C), Color(0xFFE64A19)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static BoxShadow cardShadow = BoxShadow(
    color: const Color(0xFF1565C0).withValues(alpha: 0.10),
    blurRadius: 20,
    offset: const Offset(0, 6),
  );
  static BoxShadow softShadow = BoxShadow(
    color: Colors.black.withValues(alpha: 0.06),
    blurRadius: 12,
    offset: const Offset(0, 4),
  );
  static BoxShadow elevatedShadow = BoxShadow(
    color: const Color(0xFF1565C0).withValues(alpha: 0.22),
    blurRadius: 24,
    offset: const Offset(0, 8),
  );
}
