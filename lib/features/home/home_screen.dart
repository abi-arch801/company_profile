import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_image.dart';
import '../../data/dummy/dummy_products.dart';
import '../../data/dummy/dummy_services.dart';
import '../../data/dummy/dummy_portfolio.dart';
import '../products/product_list_screen.dart';
import '../products/product_detail_screen.dart';
import '../services/services_screen.dart';
import '../portfolio/portfolio_list_screen.dart';
import '../portfolio/portfolio_detail_screen.dart';
import '../downloads/downloads_screen.dart';
import '../contact/contact_screen.dart';
import '../quotation/quotation_screen.dart';
import '../gallery/gallery_screen.dart';
import '../faq/faq_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _bannerIdx = 0;
final CarouselSliderController _ctrl = CarouselSliderController();

  static const _banners = [
    _Banner('Solusi IPAL\nTerpercaya', 'Teknologi pengolahan air limbah terdepan untuk lingkungan Indonesia yang lebih bersih.', '13+ Tahun Pengalaman', 'https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?w=900&q=80'),
    _Banner('Kualitas\nBerstandar ISO', 'Bersertifikat ISO 9001:2015 & ISO 14001:2015. Mutu terjamin untuk setiap proyek kami.', 'ISO 9001 & 14001', 'https://images.unsplash.com/photo-1542621334-a254cf47733d?w=900&q=80'),
    _Banner('500+ Proyek\nSelesai', 'Dipercaya oleh berbagai sektor — industri, kesehatan, perhotelan, dan perumahan di 34 provinsi.', '34 Provinsi Indonesia', 'https://images.unsplash.com/photo-1467533003447-e295ff1b0435?w=900&q=80'),
  ];

  PageRoute _r(Widget w) => MaterialPageRoute(builder: (_) => w);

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
        _appBar(),
        SliverToBoxAdapter(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _banner(),
          _stats(),
          const SizedBox(height: 28),
          _quickActions(),
          const SizedBox(height: 28),
          _products(),
          const SizedBox(height: 28),
          _services(),
const SizedBox(height: 20),
_portfolio(),
const SizedBox(height: 8),
_whyUs(),
const SizedBox(height: 10),
_cta(),
const SizedBox(height: 20),
        ])),
      ]),
    );
  }

  Widget _appBar() {
    return SliverAppBar(
      floating: true, snap: true,
      backgroundColor: AppColors.primary, elevation: 0,
      titleSpacing: 16,
      title: Row(children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
          child: Center(child: ShaderMask(
            shaderCallback: (b) => AppColors.primaryGradient.createShader(b),
            child: const Text('OTI', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
          )),
        ),
        const SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          const Text('Ositech', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800, height: 1)),
          Text(AppStrings.companyName, style: TextStyle(color: Colors.white.withValues(alpha: 0.65), fontSize: 9.5, fontWeight: FontWeight.w400)),
        ]),
      ]),
      actions: [
        IconButton(
          icon: Container(padding: const EdgeInsets.all(7), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.download_rounded, color: Colors.white, size: 18)),
          onPressed: () => Navigator.push(context, _r(const DownloadsScreen())),
        ),
        IconButton(
          icon: Container(padding: const EdgeInsets.all(7), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.help_outline_rounded, color: Colors.white, size: 18)),
          onPressed: () => Navigator.push(context, _r(const FaqScreen())),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _banner() {
  return Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
    child: Column(
      children: [
        CarouselSlider(
          carouselController: _ctrl,
          options: CarouselOptions(
            height: 280,
            viewportFraction: 1,
            autoPlay: true,
            enlargeCenterPage: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayCurve: Curves.easeInOutCubic,
            onPageChanged: (i, _) => setState(() => _bannerIdx = i),
          ),
          items: _banners.map((b) => _bannerItem(b)).toList(),
        ),
        const SizedBox(height: 14),
        AnimatedSmoothIndicator(
          activeIndex: _bannerIdx,
          count: _banners.length,
          effect: const ExpandingDotsEffect(
            dotHeight: 7,
            dotWidth: 7,
            activeDotColor: AppColors.primary,
            dotColor: AppColors.divider,
            expansionFactor: 4,
          ),
        ),
      ],
    ),
  );
}

Widget _bannerItem(_Banner b) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(28),
    child: Stack(
      fit: StackFit.expand,
      children: [
        AppImage(url: b.imageUrl),
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xEE071B2E),
                Color(0xAA1565C0),
                Color(0x330288D1),
              ],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
          ),
        ),
        Positioned(
          right: -40,
          top: -30,
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 0, 22, 26),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                ),
                child: Text(
                  b.tag,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                b.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  height: 1.12,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                b.subtitle,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.86),
                  fontSize: 13,
                  height: 1.55,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

  Widget _stats() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [AppColors.cardShadow],
      ),
      child: Row(children: [
        _statItem('500+', 'Proyek', Icons.check_circle_outline_rounded),
        _vdiv(), _statItem('13+', 'Tahun', Icons.calendar_month_rounded),
        _vdiv(), _statItem('34', 'Provinsi', Icons.map_outlined),
        _vdiv(), _statItem('ISO', 'Certified', Icons.verified_outlined),
      ]),
    );
  }

  Widget _statItem(String v, String l, IconData icon) => Expanded(child: Column(children: [
    Icon(icon, color: Colors.white70, size: 19),
    const SizedBox(height: 5),
    Text(v, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
    Text(l, style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 10.5, fontWeight: FontWeight.w500)),
  ]));

  Widget _vdiv() => Container(width: 1, height: 44, color: Colors.white.withValues(alpha: 0.2));

  Widget _quickActions() {
    final actions = [
      _QA(Icons.request_quote_rounded, 'Penawaran', AppColors.primary, () => Navigator.push(context, _r(const QuotationScreen()))),
      _QA(Icons.photo_library_rounded, 'Galeri', AppColors.accent, () => Navigator.push(context, _r(const GalleryScreen()))),
      _QA(Icons.help_rounded, 'FAQ', AppColors.success, () => Navigator.push(context, _r(const FaqScreen()))),
      _QA(Icons.download_rounded, 'Download', AppColors.warning, () => Navigator.push(context, _r(const DownloadsScreen()))),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionHeader(title: 'Layanan Cepat', subtitle: 'Akses fitur utama dengan cepat'),
        const SizedBox(height: 14),
        Row(children: actions.map((a) => Expanded(child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: GestureDetector(
            onTap: a.onTap,
            child: AppCard(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Column(children: [
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(color: a.color.withValues(alpha: 0.12), shape: BoxShape.circle),
                  child: Icon(a.icon, color: a.color, size: 22),
                ),
                const SizedBox(height: 8),
                Text(a.label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textDark), textAlign: TextAlign.center),
              ]),
            ),
          ),
        ))).toList()),
      ]),
    );
  }

  Widget _products() {
    final featured = dummyProducts.take(4).toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SectionHeader(
          title: 'Produk Unggulan',
          subtitle: 'IPAL kapasitas 3.5 – 80 m³',
          actionLabel: 'Lihat Semua',
          onAction: () => Navigator.push(context, _r(const ProductListScreen())),
        ),
      ),
      const SizedBox(height: 14),
      SizedBox(
        height: 250,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: featured.length,
          separatorBuilder: (_, __) => const SizedBox(width: 14),
          itemBuilder: (ctx, i) {
            final p = featured[i];
            return GestureDetector(
              onTap: () => Navigator.push(ctx, _r(ProductDetailScreen(product: p))),
              child: Container(
                width: 190,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [AppColors.softShadow],
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Stack(children: [
                    AppImage(url: p.imageUrl, height: 130, width: 190, borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
                    if (p.badge.isNotEmpty)
                      Positioned(top: 10, left: 10, child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(gradient: AppColors.accentGradient, borderRadius: BorderRadius.circular(20)),
                        child: Text(p.badge, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
                      )),
                  ]),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(p.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: AppColors.textDark)),
                      const SizedBox(height: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(20)),
                        child: Text(p.capacity, style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w700)),
                      ),
                      const SizedBox(height: 7),
                      Text(p.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, color: AppColors.textMuted, height: 1.4)),
                    ]),
                  ),
                ]),
              ),
            );
          },
        ),
      ),
    ]);
  }

  Widget _services() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SectionHeader(title: 'Layanan Kami', subtitle: 'End-to-end solusi IPAL', actionLabel: 'Semua',
          onAction: () => Navigator.push(context, _r(const ServicesScreen()))),
      ),
      const SizedBox(height: 14),
      SizedBox(
        height: 106,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: dummyServices.length,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (ctx, i) {
            final s = dummyServices[i];
            return GestureDetector(
              onTap: () => Navigator.push(ctx, _r(const ServicesScreen())),
              child: Container(
                width: 100,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16), boxShadow: [AppColors.softShadow]),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12)), child: Icon(s.icon, color: Colors.white, size: 20)),
                  const SizedBox(height: 8),
                  Text(s.title, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.textDark, height: 1.3)),
                ]),
              ),
            );
          },
        ),
      ),
    ]);
  }

  Widget _portfolio() {
    final items = dummyPortfolio.take(2).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHeader(title: 'Portfolio Proyek', subtitle: '500+ proyek di seluruh Indonesia', actionLabel: 'Lihat Semua', onAction: () => Navigator.push(context, _r(const PortfolioListScreen()))),
        const SizedBox(height: 14),
        ...items.map((p) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: GestureDetector(
            onTap: () => Navigator.push(context, _r(PortfolioDetailScreen(portfolio: p))),
            child: Container(
              height: 165,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), boxShadow: [AppColors.softShadow]),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(fit: StackFit.expand, children: [
                  AppImage(url: p.imageUrl),
                  Container(decoration: const BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, Color(0xDD0D2137)], begin: Alignment.topCenter, end: Alignment.bottomCenter))),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('${p.sectorIcon} ${p.sector}', style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 3),
                      Text(p.name, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Row(children: [
                        const Icon(Icons.location_on_rounded, color: Colors.white60, size: 12), const SizedBox(width: 3),
                        Flexible(child: Text(p.location, style: const TextStyle(color: Colors.white60, fontSize: 11), overflow: TextOverflow.ellipsis)),
                        const SizedBox(width: 10),
                        const Icon(Icons.water_drop_rounded, color: Colors.white60, size: 12), const SizedBox(width: 3),
                        Text(p.capacity, style: const TextStyle(color: Colors.white60, fontSize: 11)),
                      ]),
                    ]),
                  ),
                ]),
              ),
            ),
          ),
        )),
      ]),
    );
  }

  Widget _whyUs() {
  final items = [
    const _FeatureItem(
      Icons.verified_rounded,
      'ISO Certified',
      'ISO 9001 & 14001',
      AppColors.primary,
    ),
    const _FeatureItem(
      Icons.engineering_rounded,
      'Tim Ahli',
      'Insinyur 10+ tahun',
      AppColors.accent,
    ),
    const _FeatureItem(
      Icons.speed_rounded,
      'Efisiensi Tinggi',
      'BOD removal ≥97%',
      AppColors.success,
    ),
    const _FeatureItem(
      Icons.support_agent_rounded,
      'After Sales',
      'Support 24/7',
      AppColors.warning,
    ),
  ];

  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Keunggulan Kami',
          subtitle: 'Mengapa memilih Ositech?',
        ),

        const SizedBox(height: 10),

        GridView.builder(
  padding: EdgeInsets.zero,
  shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2.25,
          ),
          itemBuilder: (context, index) {
            final f = items[index];

            return Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [AppColors.softShadow],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: f.color.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        f.icon,
                        color: f.color,
                        size: 18,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            f.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark,
                            ),
                          ),

                          const SizedBox(height: 2),

                          Text(
                            f.subtitle,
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
            );
          },
        ),
      ],
    ),
  );
}

  Widget _cta() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: AppColors.heroGradient,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 24, offset: const Offset(0, 10))],
        ),
        child: Column(children: [
          Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), shape: BoxShape.circle), child: const Icon(Icons.water_drop_rounded, color: Colors.white, size: 32)),
          const SizedBox(height: 16),
          const Text('Butuh Solusi IPAL?', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text('Tim ahli kami siap konsultasi gratis. Diskusikan kebutuhan Anda sekarang!', textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13, height: 1.6)),
          const SizedBox(height: 20),
          Row(children: [
            Expanded(child: AppButton(
              label: 'WhatsApp', icon: Icons.chat_rounded,
              style: AppButtonStyle.whatsapp, height: 48,
              onPressed: () => _snack('Menghubungi via WhatsApp...'),
            )),
            const SizedBox(width: 12),
            Expanded(child: AppButton(
              label: 'Penawaran', icon: Icons.request_quote_rounded,
              style: AppButtonStyle.ghost, height: 48,
              onPressed: () => Navigator.push(context, _r(const QuotationScreen())),
            )),
          ]),
        ]),
      ),
    );
  }
}

class _Banner {
  final String title, subtitle, tag, imageUrl;
  const _Banner(this.title, this.subtitle, this.tag, this.imageUrl);
}
class _QA {
  final IconData icon; final String label; final Color color; final VoidCallback onTap;
  const _QA(this.icon, this.label, this.color, this.onTap);
}
class _FeatureItem {
  final IconData icon; final String title, subtitle; final Color color;
  const _FeatureItem(this.icon, this.title, this.subtitle, this.color);
}
