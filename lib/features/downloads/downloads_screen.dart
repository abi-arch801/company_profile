import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../core/widgets/filter_chips_row.dart';

class DownloadsScreen extends StatefulWidget {
  const DownloadsScreen({super.key});
  @override
  State<DownloadsScreen> createState() => _DownloadsScreenState();
}

class _DownloadsScreenState extends State<DownloadsScreen> {
  String _search = '', _cat = 'Semua';
  final Map<String, double> _progress = {};

  static const _categories = ['Semua', 'Perusahaan', 'Produk', 'Sertifikat', 'Teknis', 'Regulasi'];

  static const _docs = [
    _Doc('Company Profile Ositech 2024', 'Profil lengkap PT Utama Cipta Tata Asri', '4.2 MB', Icons.business_rounded, AppColors.primary, 'Perusahaan'),
    _Doc('Katalog Produk IPAL Lengkap', 'Spesifikasi teknis semua produk IPAL', '8.7 MB', Icons.inventory_2_rounded, AppColors.accent, 'Produk'),
    _Doc('Brosur IPAL Domestik', 'Detail IPAL 3.5 & 5 m³ untuk residensial', '2.1 MB', Icons.home_rounded, AppColors.accent, 'Produk'),
    _Doc('Brosur IPAL Klinik & RS', 'Solusi IPAL untuk fasilitas kesehatan', '2.4 MB', Icons.local_hospital_rounded, AppColors.accent, 'Produk'),
    _Doc('Brosur IPAL Industri', 'Solusi IPAL untuk kawasan industri', '3.0 MB', Icons.factory_rounded, AppColors.accent, 'Produk'),
    _Doc('Sertifikat ISO 9001:2015', 'Sertifikat Sistem Manajemen Mutu resmi', '1.1 MB', Icons.verified_rounded, AppColors.success, 'Sertifikat'),
    _Doc('Sertifikat ISO 14001:2015', 'Sertifikat Manajemen Lingkungan', '1.1 MB', Icons.eco_rounded, AppColors.success, 'Sertifikat'),
    _Doc('Sertifikat SNI', 'Sertifikat Standar Nasional Indonesia', '0.9 MB', Icons.stars_rounded, AppColors.success, 'Sertifikat'),
    _Doc('Panduan Teknis IPAL Biofilter', 'Panduan instalasi dan operasional', '12.3 MB', Icons.engineering_rounded, AppColors.warning, 'Teknis'),
    _Doc('Manual Operasional & Maintenance', 'SOP operasional & pemeliharaan operator', '5.6 MB', Icons.menu_book_rounded, AppColors.warning, 'Teknis'),
    _Doc('Spesifikasi Material & Equipment', 'Daftar material dan peralatan standar', '3.8 MB', Icons.precision_manufacturing_rounded, AppColors.warning, 'Teknis'),
    _Doc('Permen LHK No. 5/2014', 'Regulasi baku mutu air limbah KLHK', '2.3 MB', Icons.gavel_rounded, AppColors.secondary, 'Regulasi'),
    _Doc('PP No. 22/2021 (Lingkungan Hidup)', 'Peraturan terkait pengelolaan lingkungan', '4.5 MB', Icons.account_balance_rounded, AppColors.secondary, 'Regulasi'),
  ];

  List<_Doc> get _filtered => _docs.where((d) {
    final catOk = _cat == 'Semua' || d.category == _cat;
    final searchOk = _search.isEmpty || d.title.toLowerCase().contains(_search.toLowerCase());
    return catOk && searchOk;
  }).toList();

  Future<void> _download(String title) async {
    setState(() => _progress[title] = 0.0);
    for (var i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 100));
      if (mounted) setState(() => _progress[title] = i / 10);
    }
    await Future.delayed(const Duration(milliseconds: 200));
    if (mounted) {
      setState(() => _progress.remove(title));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Row(children: [
          const Icon(Icons.check_circle_rounded, color: Colors.white, size: 18), const SizedBox(width: 10),
          Expanded(child: Text('$title berhasil diunduh')),
        ]),
        backgroundColor: AppColors.success, behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), margin: const EdgeInsets.all(16),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final docs = _filtered;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        _appBar(),
        SliverToBoxAdapter(
  child: Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Column(children: [
          _searchBar(),
          FilterChipsRow(chips: _categories, selected: _cat, onSelected: (v) => setState(() => _cat = v)),
          const SizedBox(height: 4),
           ]),
  ),
),
        docs.isEmpty
            ? SliverFillRemaining(child: EmptyStateWidget(
                icon: Icons.search_off_rounded, title: 'Dokumen tidak ditemukan',
                subtitle: 'Coba ubah kata kunci atau filter kategori',
                actionLabel: 'Reset', onAction: () => setState(() { _cat = 'Semua'; _search = ''; }),
              ))
            : SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                sliver: SliverList(delegate: SliverChildBuilderDelegate(
                  (ctx, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _DocCard(doc: docs[i], progress: _progress[docs[i].title], onDownload: () => _download(docs[i].title)),
                  ),
                  childCount: docs.length,
                )),
              ),
      ]),
    );
  }

  SliverAppBar _appBar() {
  return SliverAppBar(
    expandedHeight: 145,
    pinned: true,
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    flexibleSpace: LayoutBuilder(
      builder: (context, constraints) {
        final top = MediaQuery.of(context).padding.top;
        final collapsedHeight = kToolbarHeight + top;
        final expandedHeight = 145 + top;

        final t = ((constraints.maxHeight - collapsedHeight) /
                (expandedHeight - collapsedHeight))
            .clamp(0.0, 1.0);

        final leftPadding = 56 - (40 * t);

        return FlexibleSpaceBar(
          titlePadding: EdgeInsets.fromLTRB(leftPadding, 0, 16, 14),
          title: const Text(
            'Download Center',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
          background: Container(
            decoration: const BoxDecoration(gradient: AppColors.heroGradient),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 60, 20, 52),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '${_docs.length} dokumen tersedia untuk diunduh',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

  Widget _searchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
      child: Container(
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), boxShadow: [AppColors.softShadow]),
        child: TextField(
          onChanged: (v) => setState(() => _search = v),
          decoration: InputDecoration(
            hintText: 'Cari dokumen...',
            prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textMuted, size: 20),
            suffixIcon: _search.isNotEmpty ? IconButton(icon: const Icon(Icons.clear_rounded, size: 18, color: AppColors.textMuted), onPressed: () => setState(() => _search = '')) : null,
            border: InputBorder.none, enabledBorder: InputBorder.none, focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }
}

class _Doc {
  final String title, subtitle, size, category;
  final IconData icon;
  final Color color;
  const _Doc(this.title, this.subtitle, this.size, this.icon, this.color, this.category);
}

class _DocCard extends StatelessWidget {
  final _Doc doc;
  final double? progress;
  final VoidCallback onDownload;
  const _DocCard({required this.doc, this.progress, required this.onDownload});

  @override
  Widget build(BuildContext context) {
    final loading = progress != null;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [AppColors.softShadow],
        border: Border.all(color: loading ? AppColors.primary.withValues(alpha: 0.3) : Colors.transparent, width: 1.5),
      ),
      child: Column(children: [
        Row(children: [
          Container(
            width: 54, height: 54,
            decoration: BoxDecoration(color: doc.color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(14)),
            child: Stack(alignment: Alignment.center, children: [
              Icon(doc.icon, color: doc.color, size: 26),
              Positioned(bottom: 5, right: 5, child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(color: doc.color, borderRadius: BorderRadius.circular(4)),
                child: const Text('PDF', style: TextStyle(color: Colors.white, fontSize: 7, fontWeight: FontWeight.w800)),
              )),
            ]),
          ),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(doc.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5, color: AppColors.textDark), maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 3),
            Text(doc.subtitle, style: const TextStyle(fontSize: 11.5, color: AppColors.textMuted, height: 1.4), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 5),
            Row(children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2), decoration: BoxDecoration(color: doc.color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)), child: Text(doc.category, style: TextStyle(color: doc.color, fontSize: 10, fontWeight: FontWeight.w700))),
              const SizedBox(width: 6),
              const Icon(Icons.storage_rounded, size: 11, color: AppColors.textMuted), const SizedBox(width: 3),
              Text(doc.size, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
            ]),
          ])),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: loading ? null : onDownload,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 46, height: 46,
              decoration: BoxDecoration(
                gradient: loading ? null : AppColors.primaryGradient,
                color: loading ? AppColors.primarySurface : null,
                borderRadius: BorderRadius.circular(14),
                boxShadow: loading ? [] : [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Center(child: loading
                  ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(value: progress, color: AppColors.primary, strokeWidth: 2.5))
                  : const Icon(Icons.download_rounded, color: Colors.white, size: 20)),
            ),
          ),
        ]),
        if (loading) ...[
          const SizedBox(height: 12),
          ClipRRect(borderRadius: BorderRadius.circular(4), child: LinearProgressIndicator(value: progress, backgroundColor: AppColors.primarySurface, valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary), minHeight: 4)),
          const SizedBox(height: 5),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Mengunduh...', style: TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w600)),
            Text('${((progress ?? 0) * 100).toInt()}%', style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w700)),
          ]),
        ],
      ]),
    );
  }
}
