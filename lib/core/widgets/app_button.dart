import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum AppButtonStyle { primary, outline, ghost, whatsapp, danger }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonStyle style;
  final double? width;
  final double height;
  final double borderRadius;
  final bool loading;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.style = AppButtonStyle.primary,
    this.width,
    this.height = 52,
    this.borderRadius = 14,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    switch (style) {
      case AppButtonStyle.outline:
        return _OutlineBtn(this);
      case AppButtonStyle.ghost:
        return _GhostBtn(this);
      case AppButtonStyle.whatsapp:
        return _GradientBtn(
            this, AppColors.whatsappDark, AppColors.whatsapp,
            AppColors.whatsapp.withValues(alpha: 0.35));
      case AppButtonStyle.danger:
        return _GradientBtn(
            this, AppColors.error, const Color(0xFFE53935),
            AppColors.error.withValues(alpha: 0.3));
      default:
        return _GradientBtn(
            this, AppColors.primaryDark, AppColors.primaryLight,
            AppColors.primary.withValues(alpha: 0.35));
    }
  }
}

class _GradientBtn extends StatelessWidget {
  final AppButton btn;
  final Color from, to, shadow;
  const _GradientBtn(this.btn, this.from, this.to, this.shadow);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: btn.loading ? null : btn.onPressed,
      child: Container(
        width: btn.width ?? double.infinity,
        height: btn.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
              colors: [from, to],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(btn.borderRadius),
          boxShadow: [BoxShadow(color: shadow, blurRadius: 16, offset: const Offset(0, 6))],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: btn.loading ? null : btn.onPressed,
            borderRadius: BorderRadius.circular(btn.borderRadius),
            splashColor: Colors.white.withValues(alpha: 0.2),
            child: Center(child: btn.loading
                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                : Row(mainAxisSize: MainAxisSize.min, children: [
                    if (btn.icon != null) ...[Icon(btn.icon, color: Colors.white, size: 18), const SizedBox(width: 8)],
                    Text(btn.label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                  ])),
          ),
        ),
      ),
    );
  }
}

class _OutlineBtn extends StatelessWidget {
  final AppButton btn;
  const _OutlineBtn(this.btn);
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: btn.width ?? double.infinity,
      height: btn.height,
      child: OutlinedButton(
        onPressed: btn.loading ? null : btn.onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(btn.borderRadius)),
        ),
        child: btn.loading
            ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: AppColors.primary, strokeWidth: 2.5))
            : Row(mainAxisSize: MainAxisSize.min, children: [
                if (btn.icon != null) ...[Icon(btn.icon, size: 18), const SizedBox(width: 8)],
                Text(btn.label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              ]),
      ),
    );
  }
}

class _GhostBtn extends StatelessWidget {
  final AppButton btn;
  const _GhostBtn(this.btn);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: btn.onPressed,
      child: Container(
        width: btn.width ?? double.infinity,
        height: btn.height,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(btn.borderRadius),
          border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
        ),
        child: Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (btn.icon != null) ...[Icon(btn.icon, color: Colors.white, size: 18), const SizedBox(width: 8)],
          Text(btn.label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
        ])),
      ),
    );
  }
}
