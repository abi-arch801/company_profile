import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_image.dart';
import '../../core/widgets/section_header.dart';
import '../../data/dummy/dummy_portfolio.dart';
import '../../data/dummy/dummy_products.dart';
import '../../data/dummy/dummy_services.dart';
import '../downloads/downloads_screen.dart';
import '../faq/faq_screen.dart';
import '../gallery/gallery_screen.dart';
import '../portfolio/portfolio_detail_screen.dart';
import '../portfolio/portfolio_list_screen.dart';
import '../products/product_detail_screen.dart';
import '../products/product_list_screen.dart';
import '../quotation/quotation_screen.dart';
import '../services/services_screen.dart';

/// Landing page of the app. Shows a hero carousel, quick actions, trust
/// indicators, featured products, portfolio highlights, services and a
/// final call-to-action block.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ── Layout constants ────────────────────────────────────────────────
  static const double _heroHeightFactor = 0.35;
  static const double _sectionGap = 32;
  static const double _horizontalPadding = 20;
  static const double _cardRadius = 24;

  static const List<_Banner> _banners = [
    _Banner(
      title: 'Solusi IPAL\nTerpercaya',
      subtitle:
          'Teknologi pengolahan air limbah terdepan untuk lingkungan Indonesia yang lebih bersih.',
      tag: '13+ Tahun Pengalaman',
      imageUrl:
          'https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?w=900&q=80',
    ),
    _Banner(
      title: 'Kualitas\nBerstandar ISO',
      subtitle:
          'Bersertifikat ISO 9001:2015 & ISO 14001:2015. Mutu terjamin untuk setiap proyek kami.',
      tag: 'ISO 9001 & 14001',
      imageUrl:
          'https://images.unsplash.com/photo-1542621334-a254cf47733d?w=900&q=80',
    ),
    _Banner(
      title: '500+ Proyek\nSelesai',
      subtitle:
          'Dipercaya oleh berbagai sektor — industri, kesehatan, perhotelan, dan perumahan di 34 provinsi.',
      tag: '34 Provinsi Indonesia',
      imageUrl:
          'https://images.unsplash.com/photo-1467533003447-e295ff1b0435?w=900&q=80',
    ),
  ];

  final CarouselSliderController _carouselController =
      CarouselSliderController();

  int _bannerIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeroSection(screenHeight),
                const SizedBox(height: 24),
                _buildQuickActions(),
                const SizedBox(height: 16),
                _buildTrustIndicators(),
                const SizedBox(height: _sectionGap),
                _buildFeaturedProducts(),
                const SizedBox(height: _sectionGap),
                _buildPortfolioShowcase(),
                const SizedBox(height: _sectionGap),
                _buildServicesGrid(),
                const SizedBox(height: _sectionGap),
                _buildCallToAction(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Navigation helpers ──────────────────────────────────────────────

  void _navigateTo(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════════
  // APP BAR
  // ════════════════════════════════════════════════════════════════════

  Widget _buildAppBar() {
    return SliverAppBar(
      floating: true,
      snap: true,
      backgroundColor: AppColors.primary,
      elevation: 0,
      titleSpacing: 16,
      title: _buildAppBarTitle(),
      actions: [
        _buildAppBarAction(
          icon: Icons.download_rounded,
          onPressed: () => _navigateTo(const DownloadsScreen()),
        ),
        _buildAppBarAction(
          icon: Icons.help_outline_rounded,
          onPressed: () => _navigateTo(const FaqScreen()),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildAppBarTitle() {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: ShaderMask(
              shaderCallback: (bounds) =>
                  AppColors.primaryGradient.createShader(bounds),
              child: const Text(
                'OTI',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ositech',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
            Text(
              AppStrings.companyName,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.65),
                fontSize: 9.5,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAppBarAction({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      icon: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
      onPressed: onPressed,
    );
  }

  // ════════════════════════════════════════════════════════════════════
  // HERO SECTION  (~35% of screen height)
  // ════════════════════════════════════════════════════════════════════

  Widget _buildHeroSection(double screenHeight) {
    final heroHeight = screenHeight * _heroHeightFactor;

    return Column(
      children: [
        CarouselSlider(
          carouselController: _carouselController,
          options: CarouselOptions(
            height: heroHeight,
            viewportFraction: 1,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayCurve: Curves.easeInOutCubic,
            onPageChanged: (index, _) =>
                setState(() => _bannerIndex = index),
          ),
          items: _banners.map(_buildHeroItem).toList(),
        ),
        const SizedBox(height: 14),
        AnimatedSmoothIndicator(
          activeIndex: _bannerIndex,
          count: _banners.length,
          effect: const ExpandingDotsEffect(
            dotHeight: 6,
            dotWidth: 6,
            activeDotColor: AppColors.primary,
            dotColor: AppColors.divider,
            expansionFactor: 4,
          ),
        ),
      ],
    );
  }

  Widget _buildHeroItem(_Banner banner) {
    return Stack(
      fit: StackFit.expand,
      children: [
        AppImage(url: banner.imageUrl),
        _buildHeroOverlayGradient(),
        _buildHeroDecorativeCircles(),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroTagPill(banner.tag),
              const SizedBox(height: 10),
              Text(
                banner.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  height: 1.12,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                banner.subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.80),
                  fontSize: 13,
                  height: 1.55,
                ),
              ),
              const SizedBox(height: 16),
              _buildHeroActionsRow(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeroOverlayGradient() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xF0071E2C),
            Color(0xBB0A4D68),
            Color(0x55088395),
          ],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        ),
      ),
    );
  }

  Widget _buildHeroDecorativeCircles() {
    return Stack(
      children: [
        Positioned(
          right: -50,
          top: -40,
          child: Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          right: 20,
          bottom: 30,
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.accent.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroTagPill(String tag) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.4)),
      ),
      child: Text(
        tag,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  Widget _buildHeroActionsRow() {
    return Row(
      children: [
        GestureDetector(
          onTap: () => _navigateTo(const QuotationScreen()),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.4),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.request_quote_rounded, color: Colors.white, size: 16),
                SizedBox(width: 6),
                Text(
                  'Minta Penawaran',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        _buildHeroStatsChip(),
      ],
    );
  }

  Widget _buildHeroStatsChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            '500+ Proyek',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════════
  // QUICK ACTIONS — 2×2 grid
  // ════════════════════════════════════════════════════════════════════

  List<_QuickAction> get _quickActions => [
        _QuickAction(
          icon: Icons.request_quote_rounded,
          label: 'Penawaran',
          color: AppColors.primary,
          description: 'Dapatkan harga terbaik',
          onTap: () => _navigateTo(const QuotationScreen()),
        ),
        _QuickAction(
          icon: Icons.photo_library_rounded,
          label: 'Galeri',
          color: AppColors.secondary,
          description: 'Lihat dokumentasi kami',
          onTap: () => _navigateTo(const GalleryScreen()),
        ),
        _QuickAction(
          icon: Icons.help_rounded,
          label: 'FAQ',
          color: AppColors.accent,
          description: 'Pertanyaan umum',
          onTap: () => _navigateTo(const FaqScreen()),
        ),
        _QuickAction(
          icon: Icons.download_rounded,
          label: 'Download',
          color: AppColors.warning,
          description: 'Brosur & dokumen',
          onTap: () => _navigateTo(const DownloadsScreen()),
        ),
      ];

  Widget _buildQuickActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            title: 'Layanan Cepat',
            subtitle: 'Akses fitur utama dengan mudah',
          ),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 3.1,
            children: _quickActions.map(_buildQuickActionCard).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard(_QuickAction action) {
    return GestureDetector(
      onTap: action.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [AppColors.softShadow],
          border: Border.all(
            color: action.color.withValues(alpha: 0.12),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: action.color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(action.icon, color: action.color, size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      action.label,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      action.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════════
  // TRUST INDICATORS
  // ════════════════════════════════════════════════════════════════════

  static const List<_Stat> _stats = [
    _Stat('500+', 'Proyek', Icons.check_circle_outline_rounded),
    _Stat('13+', 'Tahun', Icons.calendar_month_rounded),
    _Stat('34', 'Provinsi', Icons.map_outlined),
    _Stat('ISO', 'Certified', Icons.verified_outlined),
  ];

  Widget _buildTrustIndicators() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(_cardRadius),
        boxShadow: [AppColors.cardShadow],
      ),
      child: Row(
        children: [
          for (var i = 0; i < _stats.length; i++)
            Expanded(
              child: Row(
                children: [
                  Expanded(child: _buildStatColumn(_stats[i])),
                  if (i < _stats.length - 1)
                    Container(
                      width: 1,
                      height: 44,
                      color: Colors.white.withValues(alpha: 0.2),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(_Stat stat) {
    return Column(
      children: [
        Icon(stat.icon, color: Colors.white70, size: 20),
        const SizedBox(height: 5),
        Text(
          stat.value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
        Text(
          stat.label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.70),
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // ════════════════════════════════════════════════════════════════════
  // FEATURED PRODUCTS — large horizontal cards
  // ════════════════════════════════════════════════════════════════════

  Widget _buildFeaturedProducts() {
    final featured = dummyProducts.take(4).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
          child: SectionHeader(
            title: 'Produk Unggulan',
            subtitle: 'IPAL kapasitas 3.5 – 80 m³',
            actionLabel: 'Lihat Semua',
            onAction: () => _navigateTo(const ProductListScreen()),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 280,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
            itemCount: featured.length,
            separatorBuilder: (_, __) => const SizedBox(width: 16),
            itemBuilder: (context, index) =>
                _buildProductCard(context, featured[index]),
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(BuildContext context, dynamic product) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductDetailScreen(product: product),
        ),
      ),
      child: Container(
        width: 210,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(_cardRadius),
          boxShadow: [AppColors.softShadow],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProductImage(product),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      color: AppColors.textDark,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.primarySurface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      product.capacity,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textMuted,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage(dynamic product) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(_cardRadius)),
          child: AppImage(url: product.imageUrl, height: 150, width: 210),
        ),
        if (product.badge.isNotEmpty)
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                gradient: AppColors.accentGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                product.badge,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        Positioned(
          bottom: 10,
          right: 10,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.9),
              shape: BoxShape.circle,
              boxShadow: [AppColors.softShadow],
            ),
            child: const Icon(
              Icons.arrow_forward_rounded,
              size: 14,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }

  // ════════════════════════════════════════════════════════════════════
  // PORTFOLIO SHOWCASE — masonry-style 2-col
  // ════════════════════════════════════════════════════════════════════

  Widget _buildPortfolioShowcase() {
    final items = dummyPortfolio.take(4).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Portfolio Proyek',
            subtitle: '500+ proyek di seluruh Indonesia',
            actionLabel: 'Lihat Semua',
            onAction: () => _navigateTo(const PortfolioListScreen()),
          ),
          const SizedBox(height: 16),
          // Masonry 2-col: left column gets items 0 & 2, right gets 1 & 3.
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    if (items.isNotEmpty)
                      _buildPortfolioCard(items[0], tall: true),
                    const SizedBox(height: 12),
                    if (items.length > 2)
                      _buildPortfolioCard(items[2], tall: false),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  children: [
                    const SizedBox(height: 28),
                    if (items.length > 1)
                      _buildPortfolioCard(items[1], tall: false),
                    const SizedBox(height: 12),
                    if (items.length > 3)
                      _buildPortfolioCard(items[3], tall: true),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPortfolioCard(dynamic portfolio, {required bool tall}) {
    return GestureDetector(
      onTap: () => _navigateTo(PortfolioDetailScreen(portfolio: portfolio)),
      child: Container(
        height: tall ? 190 : 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [AppColors.softShadow],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppImage(url: portfolio.imageUrl),
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.transparent, Color(0xDD071E2C)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.accent.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Text(
                        '${portfolio.sectorIcon} ${portfolio.sector}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      portfolio.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_rounded,
                          color: Colors.white60,
                          size: 10,
                        ),
                        const SizedBox(width: 2),
                        Flexible(
                          child: Text(
                            portfolio.location,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════════
  // SERVICES GRID — 2-col modern
  // ════════════════════════════════════════════════════════════════════

  Widget _buildServicesGrid() {
    final services = dummyServices.take(6).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Layanan Kami',
            subtitle: 'End-to-end solusi IPAL',
            actionLabel: 'Semua',
            onAction: () => _navigateTo(const ServicesScreen()),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: services.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.4,
            ),
            itemBuilder: (context, index) =>
                _buildServiceCard(services[index]),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard(dynamic service) {
    return GestureDetector(
      onTap: () => _navigateTo(const ServicesScreen()),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [AppColors.softShadow],
          border: Border.all(color: AppColors.divider, width: 0.8),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(service.icon, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                service.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                  height: 1.35,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════════
  // CTA SECTION — full-width premium
  // ════════════════════════════════════════════════════════════════════

  Widget _buildCallToAction() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          gradient: AppColors.heroGradient,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.30),
              blurRadius: 30,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ..._buildCtaDecorativeCircles(),
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.water_drop_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Butuh Solusi IPAL?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tim ahli kami siap konsultasi gratis.\n'
                  'Diskusikan kebutuhan Anda sekarang!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.78),
                    fontSize: 13.5,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 24),
                _buildCtaButtonsRow(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildCtaDecorativeCircles() {
    return [
      Positioned(
        right: -16,
        top: -20,
        child: Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            shape: BoxShape.circle,
          ),
        ),
      ),
      Positioned(
        left: -10,
        bottom: -24,
        child: Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: AppColors.accent.withValues(alpha: 0.10),
            shape: BoxShape.circle,
          ),
        ),
      ),
    ];
  }

  Widget _buildCtaButtonsRow() {
    return Row(
      children: [
        Expanded(
          child: AppButton(
            label: 'WhatsApp',
            icon: Icons.chat_rounded,
            style: AppButtonStyle.whatsapp,
            height: 52,
            onPressed: () => _showSnack('Menghubungi via WhatsApp...'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: AppButton(
            label: 'Penawaran',
            icon: Icons.request_quote_rounded,
            style: AppButtonStyle.ghost,
            height: 52,
            onPressed: () => _navigateTo(const QuotationScreen()),
          ),
        ),
      ],
    );
  }
}

// ══════════════════════════════════════════════════════════════════════
// DATA CLASSES
// ══════════════════════════════════════════════════════════════════════

@immutable
class _Banner {
  final String title;
  final String subtitle;
  final String tag;
  final String imageUrl;

  const _Banner({
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.imageUrl,
  });
}

@immutable
class _QuickAction {
  final IconData icon;
  final String label;
  final Color color;
  final String description;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.description,
    required this.onTap,
  });
}

@immutable
class _Stat {
  final String value;
  final String label;
  final IconData icon;

  const _Stat(this.value, this.label, this.icon);
}