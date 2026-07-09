import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_image.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../core/widgets/filter_chips_row.dart';
import '../../data/dummy/dummy_portfolio.dart';
import '../../data/models/portfolio_model.dart';
import 'portfolio_detail_screen.dart';

class PortfolioListScreen extends StatefulWidget {
  const PortfolioListScreen({super.key});
  @override
  State<PortfolioListScreen> createState() => _PortfolioListScreenState();
}

class _PortfolioListScreenState extends State<PortfolioListScreen> {
  String _sector = 'Semua';

  List<String> get _sectors => ['Semua', ...dummyPortfolio.map((p) => p.sector).toSet()];
  List<PortfolioModel> get _filtered => _sector == 'Semua' ? dummyPortfolio : dummyPortfolio.where((p) => p.sector == _sector).toList();

  @override
  Widget build(BuildContext context) {
    final list = _filtered;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        _appBar(),
        SliverToBoxAdapter(
  child: Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Column(
      children: [
        FilterChipsRow(
          chips: _sectors,
          selected: _sector,
          onSelected: (v) => setState(() => _sector = v),
        ),
        const SizedBox(height: 4),
      ],
    ),
  ),
),
        list.isEmpty
            ? const SliverFillRemaining(child: EmptyStateWidget(icon: Icons.work_off_rounded, title: 'Tidak ada proyek', subtitle: 'Coba ubah filter sektor'))
            : SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                sliver: SliverList(delegate: SliverChildBuilderDelegate(
                  (ctx, i) => Padding(padding: const EdgeInsets.only(bottom: 20), child: _PortfolioCard(portfolio: list[i])),
                  childCount: list.length,
                )),
              ),
      ]),
    );
  }

  SliverAppBar _appBar() {
  final hasBackButton = Navigator.canPop(context);

  return SliverAppBar(
    expandedHeight: 190,
    pinned: true,
    centerTitle: false,
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    flexibleSpace: LayoutBuilder(
      builder: (context, constraints) {
        final double leftPadding;
        if (hasBackButton) {
          final top = MediaQuery.of(context).padding.top;
          final collapsedHeight = kToolbarHeight + top;
          final expandedHeight = 190 + top;

          final t = ((constraints.maxHeight - collapsedHeight) /
                  (expandedHeight - collapsedHeight))
              .clamp(0.0, 1.0);

          // t = 1 saat expanded (title di kiri), t = 0 saat collapsed
          // (title bergeser ke kanan supaya tidak bertumpukan dengan tombol back).
          leftPadding = 16 + (40 * (1 - t));
        } else {
          leftPadding = 16;
        }

        return FlexibleSpaceBar(
          titlePadding: EdgeInsets.fromLTRB(leftPadding, 0, 16, 14),
          title: const Text(
            'Portfolio Proyek',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
          background: const _PortfolioHeaderBackground(),
        );
      },
    ),
  );
}
}

class _PortfolioCard extends StatelessWidget {
  final PortfolioModel portfolio;
  const _PortfolioCard({required this.portfolio});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => PortfolioDetailScreen(portfolio: portfolio))),
      child: Container(
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(22), boxShadow: [AppColors.softShadow]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Stack(children: [
            AppImage(url: portfolio.imageUrl, height: 210, width: double.infinity, borderRadius: const BorderRadius.vertical(top: Radius.circular(22))),
            Container(height: 210, decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Color(0xBB000000)], stops: [0.35, 1.0]), borderRadius: BorderRadius.vertical(top: Radius.circular(22)))),
            Positioned(top: 14, left: 14, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(gradient: AppColors.accentGradient, borderRadius: BorderRadius.circular(20)),
              child: Text('${portfolio.sectorIcon} ${portfolio.sector}', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
            )),
            Positioned(top: 14, right: 14, child: Row(children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(20)),
                child: Text(portfolio.year, style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w800)),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(color: AppColors.success.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(20)),
                child: Text(portfolio.status, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
              ),
            ])),
            Positioned(bottom: 16, left: 16, right: 16, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(portfolio.name, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800, height: 1.2), maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 8),
              Row(children: [
                const Icon(Icons.location_on_rounded, color: Colors.white70, size: 12), const SizedBox(width: 3),
                Flexible(child: Text(portfolio.location, style: const TextStyle(color: Colors.white70, fontSize: 11), overflow: TextOverflow.ellipsis)),
                const SizedBox(width: 12),
                const Icon(Icons.water_drop_rounded, color: Colors.white70, size: 12), const SizedBox(width: 3),
                Text(portfolio.capacity, style: const TextStyle(color: Colors.white70, fontSize: 11)),
              ]),
            ])),
          ]),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(portfolio.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: AppColors.textBody, fontSize: 13, height: 1.6)),
              const SizedBox(height: 12),
              Row(children: [
                Container(padding: const EdgeInsets.all(7), decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.person_rounded, color: AppColors.primary, size: 14)),
                const SizedBox(width: 8),
                Expanded(child: Text('Klien: ${portfolio.client}', style: const TextStyle(color: AppColors.textMuted, fontSize: 12, fontWeight: FontWeight.w500))),
                if (portfolio.duration.isNotEmpty) Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(20)),
                  child: Text(portfolio.duration, style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(20)),
                  child: const Row(mainAxisSize: MainAxisSize.min, children: [
                    Text('Detail', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)), SizedBox(width: 4),
                    Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 13),
                  ]),
                ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _PortfolioHeaderBackground extends StatelessWidget {
  const _PortfolioHeaderBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.heroGradient),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 56, 20, 60),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Text(
              'Proyek yang telah kami selesaikan',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _badge('500+', 'Proyek'),
                const SizedBox(width: 10),
                _badge('34', 'Provinsi'),
                const SizedBox(width: 10),
                _badge('13+', 'Tahun'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _badge(String v, String l) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white.withValues(alpha: 0.25))),
    child: Column(children: [
      Text(v, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15)),
      Text(l, style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 10)),
    ]),
  );
}