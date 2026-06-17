import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class StatisticCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color? iconColor;

  const StatisticCard({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final color = iconColor ?? Colors.white;
    return Column(children: [
      Icon(icon, color: color.withValues(alpha: 0.8), size: 20),
      const SizedBox(height: 6),
      Text(value, style: TextStyle(
          color: color, fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
      Text(label, style: TextStyle(
          color: color.withValues(alpha: 0.7), fontSize: 11, fontWeight: FontWeight.w500)),
    ]);
  }
}

class StatRow extends StatelessWidget {
  final List<_Stat> stats;
  final LinearGradient? gradient;

  const StatRow({super.key, required this.stats, this.gradient});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      decoration: BoxDecoration(
        gradient: gradient ?? AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [AppColors.cardShadow],
      ),
      child: Row(
        children: stats.asMap().entries.map((e) {
          return Expanded(child: Row(children: [
            Expanded(child: StatisticCard(
              value: e.value.value,
              label: e.value.label,
              icon: e.value.icon,
            )),
            if (e.key < stats.length - 1)
              Container(width: 1, height: 44, color: Colors.white.withValues(alpha: 0.2)),
          ]));
        }).toList(),
      ),
    );
  }
}

class _Stat {
  final String value, label;
  final IconData icon;
  const _Stat(this.value, this.label, this.icon);
}

class InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;
  final Color? bg;

  const InfoChip({
    super.key,
    required this.icon,
    required this.text,
    required this.color,
    this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg ?? color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 12, color: color),
        const SizedBox(width: 5),
        Flexible(child: Text(text, overflow: TextOverflow.ellipsis,
            style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700))),
      ]),
    );
  }
}
