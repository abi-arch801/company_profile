import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_button.dart';
import '../downloads/downloads_screen.dart';
import '../contact/contact_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        _appBar(),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _statsCard(),
            const SizedBox(height: 20),
            _section('Profil Perusahaan', Icons.business_rounded, _profile()),
            const SizedBox(height: 16),
            _section('Visi Perusahaan', Icons.visibility_rounded, _visi()),
            const SizedBox(height: 16),
            _section('Misi Perusahaan', Icons.flag_rounded, _misi()),
            const SizedBox(height: 16),
            _section('Keunggulan Kami', Icons.star_rounded, _advantages()),
            const SizedBox(height: 16),
            _section('Legalitas & Sertifikasi', Icons.verified_rounded, _legal()),
            const SizedBox(height: 16),
            _section('Penghargaan', Icons.workspace_premium_rounded, _certs()),
            const SizedBox(height: 16),
            _section('Kantor & Kontak', Icons.location_on_rounded, _location(context)),
            const SizedBox(height: 24),
            _actions(context),
          ]),
        )),
      ]),
    );
  }

  SliverAppBar _appBar() {
  return SliverAppBar(
    expandedHeight: 220,
    pinned: true,
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    flexibleSpace: LayoutBuilder(
      builder: (context, constraints) {
        final top = MediaQuery.of(context).padding.top;
        final collapsedHeight = kToolbarHeight + top;
        final expandedHeight = 220 + top;

        final t = ((constraints.maxHeight - collapsedHeight) /
                (expandedHeight - collapsedHeight))
            .clamp(0.0, 1.0);

        final leftPadding = 56 - (40 * t);

        return FlexibleSpaceBar(
          titlePadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          title: const Text(
            'Tentang Kami',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 17,
            ),
          ),
          background: Container(
            decoration: const BoxDecoration(
              gradient: AppColors.heroGradient,
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -30,
                  top: -30,
                  child: Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.04),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  left: -20,
                  bottom: -30,
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.04),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    20,
                    60,
                    20,
                    60,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
children: [
  Container(
    width: 72,
    height: 72,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.2),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Center(
      child: ShaderMask(
        shaderCallback: (b) =>
            AppColors.primaryGradient.createShader(b),
        child: const Text(
          'OTI',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
      ),
    ),
  ),
  const SizedBox(width: 16),
  Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Ositech',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(
          AppStrings.companyName,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.72),
            fontSize: 11.5,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.25),
            ),
          ),
          child: const Text(
            'Berdiri sejak 2015',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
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
  );
}

  Widget _statsCard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(20), boxShadow: [AppColors.cardShadow]),
      child: Row(children: [
        _stat('500+', 'Proyek', Icons.check_circle_outline_rounded),
        _div(), _stat('13+', 'Tahun', Icons.calendar_month_rounded),
        _div(), _stat('34', 'Provinsi', Icons.map_outlined),
        _div(), _stat('50+', 'Klien', Icons.people_outline_rounded),
      ]),
    );
  }

  Widget _stat(String v, String l, IconData icon) => Expanded(child: Column(children: [
    Icon(icon, color: Colors.white70, size: 19),
    const SizedBox(height: 5),
    Text(v, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
    Text(l, style: TextStyle(color: Colors.white.withValues(alpha: 0.72), fontSize: 11, fontWeight: FontWeight.w500)),
  ]));

  Widget _div() => Container(width: 1, height: 44, color: Colors.white.withValues(alpha: 0.2));

  Widget _section(String title, IconData icon, Widget content) {
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(padding: const EdgeInsets.all(9), decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(11)), child: Icon(icon, color: Colors.white, size: 18)),
          const SizedBox(width: 12),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.textDark)),
        ]),
        const SizedBox(height: 14),
        const Divider(color: AppColors.divider),
        const SizedBox(height: 14),
        content,
      ]),
    );
  }

  Widget _profile() => const Text(AppStrings.about, style: TextStyle(color: AppColors.textBody, fontSize: 14, height: 1.75));

  Widget _visi() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.primary.withValues(alpha: 0.15))),
    child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(Icons.format_quote_rounded, color: AppColors.primary, size: 28),
      SizedBox(width: 10),
      Expanded(child: Text(AppStrings.visi, style: TextStyle(color: AppColors.textBody, fontSize: 14, height: 1.7, fontStyle: FontStyle.italic))),
    ]),
  );

  Widget _misi() => Column(children: AppStrings.misi.asMap().entries.map((e) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 26, height: 26, decoration: const BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle), child: Center(child: Text('${e.key + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12)))),
      const SizedBox(width: 12),
      Expanded(child: Text(e.value, style: const TextStyle(color: AppColors.textBody, fontSize: 13, height: 1.6))),
    ]),
  )).toList());

  Widget _advantages() => Column(children: AppStrings.advantages.map((a) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(padding: const EdgeInsets.all(5), decoration: BoxDecoration(color: AppColors.successSurface, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.check_rounded, color: AppColors.success, size: 14)),
      const SizedBox(width: 12),
      Expanded(child: Text(a, style: const TextStyle(color: AppColors.textBody, fontSize: 13, height: 1.5))),
    ]),
  )).toList());

  Widget _legal() {
    final items = [
      (Icons.badge_rounded, 'NPWP', '12.345.678.9-012.000', AppColors.primary),
      (Icons.receipt_long_rounded, 'NIB', '1234567890123', AppColors.primary),
      (Icons.business_center_rounded, 'SIUP', '503/1234/SIUP/2010', AppColors.primary),
      (Icons.verified_user_rounded, 'ISO 9001:2015', 'Quality Management System', AppColors.accent),
      (Icons.eco_rounded, 'ISO 14001:2015', 'Environmental Management', AppColors.success),
      (Icons.stars_rounded, 'SNI', 'Standar Nasional Indonesia', AppColors.warning),
    ];
    return Column(children: items.map((it) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: it.$4.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)), child: Icon(it.$1, color: it.$4, size: 18)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(it.$2, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.textDark, fontSize: 13)),
          Text(it.$3, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
        ])),
        const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 18),
      ]),
    )).toList());
  }

  Widget _certs() {
    final certs = [
      ('ISO 9001:2015', 'Sistem Manajemen Mutu', Icons.verified_rounded, AppColors.primary),
      ('ISO 14001:2015', 'Manajemen Lingkungan', Icons.eco_rounded, AppColors.accent),
      ('SNI', 'Standar Nasional', Icons.stars_rounded, AppColors.warning),
      ('TKDN', 'Komponen DN ≥40%', Icons.flag_rounded, AppColors.success),
    ];
    return GridView.count(
      crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.7,
      children: certs.map((c) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: c.$4.withValues(alpha: 0.07), borderRadius: BorderRadius.circular(14), border: Border.all(color: c.$4.withValues(alpha: 0.2))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(c.$3, color: c.$4, size: 22),
          const SizedBox(height: 5),
          Text(c.$1, style: TextStyle(color: c.$4, fontWeight: FontWeight.w800, fontSize: 13)),
          Text(c.$2, style: const TextStyle(color: AppColors.textMuted, fontSize: 10, height: 1.4), maxLines: 2),
        ]),
      )).toList(),
    );
  }

  Widget _location(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text(AppStrings.address, style: TextStyle(color: AppColors.textBody, fontSize: 13, height: 1.7)),
      const SizedBox(height: 14),
      _contactRow(Icons.phone_rounded, AppStrings.phone, AppColors.primary),
      const SizedBox(height: 10),
      _contactRow(Icons.email_rounded, AppStrings.email, AppColors.accent),
      const SizedBox(height: 10),
      _contactRow(Icons.language_rounded, AppStrings.website, AppColors.secondary),
      const SizedBox(height: 16),
      GestureDetector(
        onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: const Text('Membuka Google Maps...'), backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), margin: const EdgeInsets.all(16),
        )),
        child: Container(
          height: 130,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(colors: [AppColors.primarySurface, AppColors.accentSurface], begin: Alignment.topLeft, end: Alignment.bottomRight),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
          ),
          child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle, boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 12)]), child: const Icon(Icons.location_on_rounded, color: Colors.white, size: 22)),
            const SizedBox(height: 10),
            const Text('Lihat di Google Maps', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 13)),
            const Text('Cikarang Barat, Bekasi, Jawa Barat', style: TextStyle(color: AppColors.textMuted, fontSize: 11)),
          ])),
        ),
      ),
    ]);
  }

  Widget _contactRow(IconData icon, String text, Color color) => Row(children: [
    Icon(icon, color: color, size: 16), const SizedBox(width: 10),
    Text(text, style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 13)),
  ]);

  Widget _actions(BuildContext context) {
    return Row(children: [
      Expanded(child: AppButton(
        label: 'Unduh CP', icon: Icons.download_rounded, style: AppButtonStyle.outline, height: 50,
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DownloadsScreen())),
      )),
      const SizedBox(width: 12),
      Expanded(child: AppButton(
        label: 'Hubungi Kami', icon: Icons.headset_mic_rounded, height: 50,
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactScreen())),
      )),
    ]);
  }
}
