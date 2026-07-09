import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});
  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _form = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _waCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();
  bool _sending = false;

  @override
  void dispose() { _nameCtrl.dispose(); _waCtrl.dispose(); _msgCtrl.dispose(); super.dispose(); }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _sending = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    _nameCtrl.clear(); _waCtrl.clear(); _msgCtrl.clear();
    setState(() => _sending = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: const Row(children: [
        Icon(Icons.check_circle_rounded, color: Colors.white, size: 18), SizedBox(width: 10),
        Expanded(child: Text('Pesan terkirim! Tim kami akan segera menghubungi Anda.')),
      ]),
      backgroundColor: AppColors.success, behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), margin: const EdgeInsets.all(16), duration: const Duration(seconds: 4),
    ));
  }

  void _snack(String msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(msg), backgroundColor: AppColors.primary, behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), margin: const EdgeInsets.all(16),
  ));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        _appBar(),
        SliverToBoxAdapter(child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            _channels(),
            const SizedBox(height: 18),
            _mapCard(),
            const SizedBox(height: 18),
            _officeHours(),
            const SizedBox(height: 18),
            _form2(),
            const SizedBox(height: 24),
          ]),
        )),
      ]),
    );
  }

  SliverAppBar _appBar() {
  return SliverAppBar(
    expandedHeight: 155,
    pinned: true,
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    flexibleSpace: LayoutBuilder(
      builder: (context, constraints) {
        final top = MediaQuery.of(context).padding.top;
        final collapsedHeight = kToolbarHeight + top;
        final expandedHeight = 155 + top;

        final t = ((constraints.maxHeight - collapsedHeight) /
                (expandedHeight - collapsedHeight))
            .clamp(0.0, 1.0);

        final leftPadding = 56 - (40 * t);

        return FlexibleSpaceBar(
          titlePadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          title: const Text(
            'Hubungi Kami',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 17,
            ),
          ),
          background: Container(
            decoration: const BoxDecoration(gradient: AppColors.heroGradient),
            child: const Padding(
              padding: EdgeInsets.fromLTRB(20, 60, 20, 52),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Kami siap membantu Anda menemukan\nsolusi IPAL terbaik — konsultasi gratis!',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      height: 1.5,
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

  Widget _channels() {
    final channels = [
      const _Channel(Icons.chat_rounded, 'WhatsApp', '+62 812-3456-7890', AppColors.whatsapp, Color(0xFFE8F8F0), 'Chat'),
      const _Channel(Icons.phone_rounded, 'Telepon', AppStrings.phone, AppColors.primary, AppColors.primarySurface, 'Telepon'),
      const _Channel(Icons.email_rounded, 'Email', AppStrings.email, AppColors.warning, AppColors.warningSurface, 'Email'),
      const _Channel(Icons.language_rounded, 'Website', AppStrings.website, AppColors.accent, AppColors.accentSurface, 'Buka'),
    ];
    return Column(children: channels.map((c) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AppCard(
        onTap: () => _snack('Membuka ${c.action}...'),
        padding: const EdgeInsets.all(14),
        child: Row(children: [
          Container(width: 50, height: 50, decoration: BoxDecoration(color: c.bg, borderRadius: BorderRadius.circular(14)), child: Icon(c.icon, color: c.color, size: 24)),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(c.label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.textDark)),
            const SizedBox(height: 2),
            Text(c.value, style: const TextStyle(fontSize: 12.5, color: AppColors.textMuted)),
          ])),
          GestureDetector(
            onTap: () => _snack('Membuka ${c.action}...'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 3))]),
              child: Text(c.action, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
            ),
          ),
        ]),
      ),
    )).toList());
  }

  Widget _mapCard() {
    return GestureDetector(
      onTap: () => _snack('Membuka Google Maps...'),
      child: Container(
        height: 155,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(colors: [AppColors.primarySurface, AppColors.accentSurface], begin: Alignment.topLeft, end: Alignment.bottomRight),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
          boxShadow: [AppColors.softShadow],
        ),
        child: Stack(children: [
          ...List.generate(3, (i) => Positioned(right: -20.0 + i * 35, top: -20.0 + i * 25, child: Container(width: 80.0 + i * 25, height: 80.0 + i * 25, decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.04), shape: BoxShape.circle)))),
          Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle, boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.35), blurRadius: 16, spreadRadius: 2)]),
              child: const Icon(Icons.location_on_rounded, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 10),
            const Text('PT Utama Cipta Tata Asri', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.textDark, fontSize: 14)),
            const Text('Cikarang Barat, Bekasi 17520', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(20)),
              child: const Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.open_in_new_rounded, size: 12, color: AppColors.primary), SizedBox(width: 4),
                Text('Buka di Google Maps', style: TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w700)),
              ]),
            ),
          ])),
        ]),
      ),
    );
  }

  Widget _officeHours() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.25), blurRadius: 16, offset: const Offset(0, 6))]),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.access_time_rounded, color: Colors.white, size: 24)),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Jam Operasional', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
          const SizedBox(height: 2),
          Text('Sen – Sab: 08.00 – 17.00 WIB', style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 12.5)),
          Text('Konsultasi darurat: 24/7 via WhatsApp', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 11)),
        ])),
        Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: AppColors.success, borderRadius: BorderRadius.circular(20)), child: const Text('BUKA', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 11))),
      ]),
    );
  }

  Widget _form2() {
    return AppCard(
      child: Form(
        key: _form,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.message_rounded, color: Colors.white, size: 20)),
            const SizedBox(width: 12),
            const Text('Kirim Pesan', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: AppColors.textDark)),
          ]),
          const SizedBox(height: 4),
          const Text('Tim kami akan merespons dalam 1×24 jam kerja', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
          const SizedBox(height: 20),
          _field(controller: _nameCtrl, label: 'Nama Lengkap', hint: 'Nama Anda', icon: Icons.person_rounded, validator: (v) => (v?.isEmpty ?? true) ? 'Nama wajib diisi' : null),
          const SizedBox(height: 14),
          _field(controller: _waCtrl, label: 'Nomor WhatsApp', hint: '08xxxxxxxxxx', icon: Icons.chat_rounded, keyboard: TextInputType.phone, validator: (v) {
            if (v?.isEmpty ?? true) return 'Nomor WA wajib diisi';
            if ((v?.length ?? 0) < 10) return 'Nomor tidak valid';
            return null;
          }),
          const SizedBox(height: 14),
          TextFormField(
            controller: _msgCtrl, maxLines: 4,
            validator: (v) {
              if (v?.isEmpty ?? true) return 'Pesan wajib diisi';
              if ((v?.length ?? 0) < 10) return 'Pesan terlalu singkat';
              return null;
            },
            decoration: InputDecoration(
              labelText: 'Pesan / Pertanyaan', hintText: 'Ceritakan kebutuhan IPAL Anda...',
              alignLabelWithHint: true,
              filled: true, fillColor: AppColors.background,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.divider)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.divider)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
              errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.error)),
            ),
          ),
          const SizedBox(height: 22),
          AppButton(label: 'Kirim Pesan', icon: Icons.send_rounded, loading: _sending, onPressed: _submit),
        ]),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label, required String hint, required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboard,
  }) {
    return TextFormField(
      controller: controller, keyboardType: keyboard, validator: validator,
      decoration: InputDecoration(
        labelText: label, hintText: hint,
        prefixIcon: Icon(icon, size: 18, color: AppColors.textMuted),
        filled: true, fillColor: AppColors.background,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.divider)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.divider)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
        errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.error)),
      ),
    );
  }
}

class _Channel {
  final IconData icon; final String label, value, action; final Color color, bg;
  const _Channel(this.icon, this.label, this.value, this.color, this.bg, this.action);
}
