import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_image.dart';
import '../../core/widgets/app_button.dart';
import '../../data/models/product_model.dart';
import '../quotation/quotation_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final ProductModel product;
  const ProductDetailScreen({super.key, required this.product});
  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;
  int _galleryIdx = 0;
  final _pageCtrl = PageController();

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() { _tab.dispose(); _pageCtrl.dispose(); super.dispose(); }

  ProductModel get p => widget.product;

  void _snack(String msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(msg), backgroundColor: AppColors.success,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: const EdgeInsets.all(16),
  ));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        _hero(),
        SliverToBoxAdapter(child: Column(children: [
          _header(),
          _tabs(),
          SizedBox(height: 280, child: TabBarView(controller: _tab, children: [
            _specsTab(), _materialsTab(), _benefitsTab(), _galleryTab(),
          ])),
          _usageSection(),
          _dimensionsBar(),
          _ctaSection(),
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
            onPageChanged: (i) => setState(() => _galleryIdx = i),
            itemCount: p.gallery.length,
            itemBuilder: (_, i) => AppImage(url: p.gallery[i]),
          ),
          Container(decoration: const BoxDecoration(gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [Colors.transparent, Color(0xAA000000)], stops: [0.5, 1.0],
          ))),
          Positioned(bottom: 18, left: 0, right: 0, child: Row(mainAxisAlignment: MainAxisAlignment.center,
            children: p.gallery.asMap().entries.map((e) {
              final sel = e.key == _galleryIdx;
              return GestureDetector(
                onTap: () => _pageCtrl.animateToPage(e.key, duration: const Duration(milliseconds: 300), curve: Curves.easeOut),
                child: AnimatedContainer(duration: const Duration(milliseconds: 250), margin: const EdgeInsets.symmetric(horizontal: 3), width: sel ? 24 : 7, height: 7, decoration: BoxDecoration(color: sel ? Colors.white : Colors.white38, borderRadius: BorderRadius.circular(4))),
              );
            }).toList(),
          )),
        ]),
      ),
    );
  }

  Widget _header() {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 22, color: AppColors.textDark, letterSpacing: -0.5)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 6, children: [
              _pill(p.capacity, AppColors.primaryGradient, Colors.white),
              _pill(p.category, null, AppColors.primary, bg: AppColors.primarySurface),
              if (p.badge.isNotEmpty) _pill(p.badge, AppColors.accentGradient, Colors.white),
            ]),
          ])),
          const SizedBox(width: 12),
          if (p.price > 0)
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              const Text('Mulai dari', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
              Text('Rp ${(p.price / 1000000).toStringAsFixed(0)}Jt', style: const TextStyle(color: AppColors.success, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
            ])
          else
            Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: AppColors.warningSurface, borderRadius: BorderRadius.circular(10)), child: const Text('Harga via\nKonsultasi', textAlign: TextAlign.center, style: TextStyle(color: AppColors.warning, fontWeight: FontWeight.w700, fontSize: 11))),
        ]),
        const SizedBox(height: 14),
        Text(p.description, style: const TextStyle(color: AppColors.textBody, fontSize: 14, height: 1.7)),
        if (p.price > 0) ...[
          const SizedBox(height: 6),
          Row(children: [
            const Icon(Icons.info_outline_rounded, size: 13, color: AppColors.textMuted),
            const SizedBox(width: 5),
            Expanded(child: Text(p.priceNote, style: const TextStyle(color: AppColors.textMuted, fontSize: 11, fontStyle: FontStyle.italic))),
          ]),
        ],
        const SizedBox(height: 16),
      ]),
    );
  }

  Widget _pill(String text, LinearGradient? gradient, Color textColor, {Color? bg}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(gradient: gradient, color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(text, style: TextStyle(color: textColor, fontWeight: FontWeight.w700, fontSize: 12)),
    );
  }

  Widget _tabs() {
    return Container(
      color: AppColors.surface,
      child: TabBar(
        controller: _tab,
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.textMuted,
        indicatorColor: AppColors.primary,
        indicatorWeight: 3,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
        isScrollable: true,
        tabs: const [Tab(text: 'Spesifikasi'), Tab(text: 'Material'), Tab(text: 'Keunggulan'), Tab(text: 'Galeri')],
      ),
    );
  }

  Widget _specsTab() {
    return Container(
      color: AppColors.surface,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
        physics: const NeverScrollableScrollPhysics(),
        itemCount: p.specs.length,
        separatorBuilder: (_, __) => const Divider(color: AppColors.divider, height: 1),
        itemBuilder: (_, i) {
          final parts = p.specs[i].split(': ');
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(children: [
              Container(width: 8, height: 8, decoration: const BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle)),
              const SizedBox(width: 14),
              Expanded(child: parts.length == 2
                  ? RichText(text: TextSpan(children: [
                      TextSpan(text: '${parts[0]}: ', style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w700, fontSize: 13)),
                      TextSpan(text: parts[1], style: const TextStyle(color: AppColors.textBody, fontSize: 13)),
                    ]))
                  : Text(p.specs[i], style: const TextStyle(color: AppColors.textBody, fontSize: 13))),
            ]),
          );
        },
      ),
    );
  }

  Widget _materialsTab() {
    return Container(
      color: AppColors.surface,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
        physics: const NeverScrollableScrollPhysics(),
        itemCount: p.materials.length,
        separatorBuilder: (_, __) => const Divider(color: AppColors.divider, height: 1),
        itemBuilder: (_, i) {
          final parts = p.materials[i].split(': ');
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(children: [
              Container(padding: const EdgeInsets.all(5), decoration: BoxDecoration(color: AppColors.accentSurface, borderRadius: BorderRadius.circular(7)), child: const Icon(Icons.check_rounded, color: AppColors.accent, size: 13)),
              const SizedBox(width: 12),
              Expanded(child: parts.length == 2
                  ? RichText(text: TextSpan(children: [
                      TextSpan(text: '${parts[0]}: ', style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w700, fontSize: 13)),
                      TextSpan(text: parts[1], style: const TextStyle(color: AppColors.textBody, fontSize: 13)),
                    ]))
                  : Text(p.materials[i], style: const TextStyle(color: AppColors.textBody, fontSize: 13))),
            ]),
          );
        },
      ),
    );
  }

  Widget _benefitsTab() {
    return Container(
      color: AppColors.surface,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
        physics: const NeverScrollableScrollPhysics(),
        itemCount: p.benefits.length,
        separatorBuilder: (_, __) => const Divider(color: AppColors.divider, height: 1),
        itemBuilder: (_, i) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(padding: const EdgeInsets.all(5), decoration: BoxDecoration(color: AppColors.successSurface, borderRadius: BorderRadius.circular(7)), child: const Icon(Icons.star_rounded, color: AppColors.success, size: 13)),
            const SizedBox(width: 12),
            Expanded(child: Text(p.benefits[i], style: const TextStyle(color: AppColors.textBody, fontSize: 13, height: 1.5))),
          ]),
        ),
      ),
    );
  }

  Widget _galleryTab() {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8),
        itemCount: p.gallery.length,
        itemBuilder: (_, i) => GestureDetector(
          onTap: () {
            setState(() => _galleryIdx = i);
            _pageCtrl.animateToPage(i, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
          },
          child: Stack(fit: StackFit.expand, children: [
            AppImage(url: p.gallery[i], borderRadius: BorderRadius.circular(10)),
            if (_galleryIdx == i)
              Container(decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.primary, width: 2.5)), child: const Center(child: Icon(Icons.check_circle_rounded, color: Colors.white, size: 22))),
          ]),
        ),
      ),
    );
  }

  Widget _usageSection() {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      margin: const EdgeInsets.only(top: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Area Penggunaan', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.textDark)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: p.usageAreas.map((a) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(color: AppColors.accentSurface, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.accent.withValues(alpha: 0.3))),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.place_rounded, size: 13, color: AppColors.accent), const SizedBox(width: 5),
            Text(a, style: const TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.w600)),
          ]),
        )).toList()),
      ]),
    );
  }

  Widget _dimensionsBar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        const Icon(Icons.straighten_rounded, color: Colors.white, size: 22), const SizedBox(width: 14),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Dimensi Unit', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500)),
          Text(p.dimensions, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
        ]),
      ]),
    );
  }

  Widget _ctaSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Column(children: [
        AppButton(label: 'Konsultasi via WhatsApp', icon: Icons.chat_rounded, style: AppButtonStyle.whatsapp, onPressed: () => _snack('Menghubungi via WhatsApp...')),
        const SizedBox(height: 12),
        AppButton(label: 'Minta Penawaran Harga', icon: Icons.request_quote_rounded, style: AppButtonStyle.outline, onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QuotationScreen()))),
      ]),
    );
  }
}
