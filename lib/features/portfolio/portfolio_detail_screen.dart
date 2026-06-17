import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_image.dart';
import '../../core/widgets/app_button.dart';
import '../../data/models/portfolio_model.dart';

class PortfolioDetailScreen extends StatefulWidget {
  final PortfolioModel portfolio;
  const PortfolioDetailScreen({super.key, required this.portfolio});
  @override
  State<PortfolioDetailScreen> createState() => _PortfolioDetailScreenState();
}

class _PortfolioDetailScreenState extends State<PortfolioDetailScreen> {
  int _imgIdx = 0;
  final _pageCtrl = PageController();
  PortfolioModel get p => widget.portfolio;

  @override
  void dispose() { _pageCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        _hero(),
        SliverToBoxAdapter(child: Column(children: [
          _info(),
          const SizedBox(height: 8),
          _description(),
          const SizedBox(height: 8),
          _timeline(),
          const SizedBox(height: 8),
          _gallery(),
          _actions(context),
          const SizedBox(height: 32),
        ])),
      ]),
    );
  }

  SliverAppBar _hero() {
    return SliverAppBar(
      expandedHeight: 310,
      pinned: true,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(fit: StackFit.expand, children: [
          PageView.builder(
            controller: _pageCtrl,
            onPageChanged: (i) => setState(() => _imgIdx = i),
            itemCount: p.gallery.length,
            itemBuilder: (_, i) => AppImage(url: p.gallery[i]),
          ),
          Container(decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Color(0xCC000000)], stops: [0.4, 1.0]))),
          Positioned(
            bottom: 16, left: 16, right: 16,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(gradient: AppColors.accentGradient, borderRadius: BorderRadius.circular(20)), child: Text('${p.sectorIcon} ${p.sector}', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
              const SizedBox(height: 8),
              Text(p.name, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900, height: 1.2)),
              const SizedBox(height: 10),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Row(children: p.gallery.asMap().entries.map((e) {
                  final sel = e.key == _imgIdx;
                  return GestureDetector(
                    onTap: () => _pageCtrl.animateToPage(e.key, duration: const Duration(milliseconds: 300), curve: Curves.easeOut),
                    child: AnimatedContainer(duration: const Duration(milliseconds: 250), margin: const EdgeInsets.only(right: 6), width: sel ? 24 : 7, height: 7, decoration: BoxDecoration(color: sel ? Colors.white : Colors.white38, borderRadius: BorderRadius.circular(4))),
                  );
                }).toList()),
                Text('${_imgIdx + 1} / ${p.gallery.length}', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12)),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _info() {
    final items = [
      (Icons.location_on_rounded, 'Lokasi', p.location, AppColors.primary),
      (Icons.water_drop_rounded, 'Kapasitas', p.capacity, AppColors.accent),
      (Icons.calendar_today_rounded, 'Tahun', p.year, AppColors.secondary),
      (Icons.person_rounded, 'Klien', p.client, AppColors.success),
      if (p.duration.isNotEmpty) (Icons.timer_rounded, 'Durasi', p.duration, AppColors.warning),
      (Icons.check_circle_rounded, 'Status', p.status, AppColors.success),
    ];
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Informasi Proyek', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: AppColors.textDark)),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12,
          childAspectRatio: 2.6, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          children: items.map((it) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: it.$4.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(12), border: Border.all(color: it.$4.withValues(alpha: 0.15))),
            child: Row(children: [
              Icon(it.$1, color: it.$4, size: 16),
              const SizedBox(width: 8),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(it.$2, style: TextStyle(color: it.$4.withValues(alpha: 0.7), fontSize: 10, fontWeight: FontWeight.w500)),
                Text(it.$3, style: TextStyle(color: it.$4, fontSize: 12, fontWeight: FontWeight.w700), overflow: TextOverflow.ellipsis),
              ])),
            ]),
          )).toList(),
        ),
      ]),
    );
  }

  Widget _description() {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Deskripsi Proyek', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: AppColors.textDark)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(14)),
          child: Text(p.description, style: const TextStyle(color: AppColors.textBody, fontSize: 14, height: 1.75)),
        ),
      ]),
    );
  }

  Widget _timeline() {
    if (p.timeline.isEmpty) return const SizedBox();
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Tahapan Proyek', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: AppColors.textDark)),
        const SizedBox(height: 14),
        ...p.timeline.asMap().entries.map((e) {
          final isLast = e.key == p.timeline.length - 1;
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Column(children: [
              Container(
                width: 32, height: 32,
                decoration: const BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
                child: Center(child: Text('${e.key + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12))),
              ),
              if (!isLast) Container(width: 2, height: 36, color: AppColors.primarySurface, margin: const EdgeInsets.symmetric(vertical: 4)),
            ]),
            const SizedBox(width: 14),
            Expanded(child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 20, top: 6),
              child: Text(e.value, style: const TextStyle(color: AppColors.textBody, fontSize: 14, fontWeight: FontWeight.w500, height: 1.5)),
            )),
          ]);
        }),
      ]),
    );
  }

  Widget _gallery() {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Dokumentasi Foto', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: AppColors.textDark)),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8),
          itemCount: p.gallery.length,
          itemBuilder: (_, i) => GestureDetector(
            onTap: () {
              setState(() => _imgIdx = i);
              _pageCtrl.animateToPage(i, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
            },
            child: Stack(fit: StackFit.expand, children: [
              AppImage(url: p.gallery[i], borderRadius: BorderRadius.circular(12)),
              if (_imgIdx == i) Container(decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.35), borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.primary, width: 2.5)), child: const Center(child: Icon(Icons.visibility_rounded, color: Colors.white, size: 22))),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _actions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(children: [
        AppButton(label: 'Konsultasi Proyek Serupa', icon: Icons.chat_rounded, style: AppButtonStyle.whatsapp,
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: const Text('Menghubungi tim proyek via WhatsApp...'), backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), margin: const EdgeInsets.all(16),
          ))),
        const SizedBox(height: 12),
        AppButton(label: 'Lihat Portfolio Lainnya', icon: Icons.grid_view_rounded, style: AppButtonStyle.outline, onPressed: () => Navigator.pop(context)),
      ]),
    );
  }
}
