import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';

class QuotationScreen extends StatefulWidget {
  const QuotationScreen({super.key});
  @override
  State<QuotationScreen> createState() => _QuotationScreenState();
}

class _QuotationScreenState extends State<QuotationScreen> {
  final _form = GlobalKey<FormState>();
  final _companyCtrl = TextEditingController();
  final _cpCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _capacityCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  String? _businessType;
  bool _sending = false;
  bool _submitted = false;

  static const _businessTypes = ['Residensial / Perumahan', 'Klinik / Puskesmas', 'Rumah Sakit', 'Hotel / Penginapan', 'Perkantoran', 'Pusat Perbelanjaan / Mall', 'Industri Makanan & Minuman', 'Industri Tekstil & Garmen', 'Industri Farmasi & Kimia', 'Kawasan Industri', 'Instansi Pemerintah', 'Pendidikan', 'Lainnya'];

  @override
  void dispose() {
    _companyCtrl.dispose(); _cpCtrl.dispose(); _phoneCtrl.dispose();
    _emailCtrl.dispose(); _locationCtrl.dispose(); _capacityCtrl.dispose(); _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    if (_businessType == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pilih jenis usaha/instansi'), backgroundColor: AppColors.error));
      return;
    }
    setState(() => _sending = true);
    await Future.delayed(const Duration(milliseconds: 2000));
    if (!mounted) return;
    setState(() { _sending = false; _submitted = true; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Permintaan Penawaran'),
        flexibleSpace: Container(decoration: const BoxDecoration(gradient: AppColors.heroGradient)),
      ),
      body: _submitted ? _successView() : _formView(),
    );
  }

  Widget _successView() {
    return Center(child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(
          width: 100, height: 100,
          decoration: const BoxDecoration(gradient: AppColors.successGradient, shape: BoxShape.circle),
          child: const Icon(Icons.check_rounded, color: Colors.white, size: 50),
        ),
        const SizedBox(height: 28),
        const Text('Permintaan Terkirim!', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24, color: AppColors.textDark, letterSpacing: -0.5)),
        const SizedBox(height: 12),
        const Text('Tim kami akan menghubungi Anda dalam 1×24 jam kerja untuk mendiskusikan kebutuhan dan memberikan penawaran terbaik.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.textBody, fontSize: 14, height: 1.7)),
        const SizedBox(height: 32),
        AppCard(
          child: Column(children: [
            _infoRow(Icons.access_time_rounded, 'Estimasi Respons', '1×24 jam kerja', AppColors.primary),
            const SizedBox(height: 12),
            _infoRow(Icons.person_rounded, 'Tim Kami', 'Sales Engineer UCTA', AppColors.accent),
            const SizedBox(height: 12),
            _infoRow(Icons.chat_rounded, 'Via WhatsApp', '+62 812-3456-7890', AppColors.whatsapp),
          ]),
        ),
        const SizedBox(height: 28),
        AppButton(
          label: 'Kembali ke Beranda', icon: Icons.home_rounded,
          onPressed: () { setState(() => _submitted = false); Navigator.pop(context); },
        ),
        const SizedBox(height: 12),
        AppButton(
          label: 'Ajukan Penawaran Lain', icon: Icons.add_rounded, style: AppButtonStyle.outline,
          onPressed: () => setState(() { _submitted = false; _companyCtrl.clear(); _cpCtrl.clear(); _phoneCtrl.clear(); _emailCtrl.clear(); _locationCtrl.clear(); _capacityCtrl.clear(); _notesCtrl.clear(); _businessType = null; }),
        ),
      ]),
    ));
  }

  Widget _infoRow(IconData icon, String label, String value, Color color) {
    return Row(children: [
      Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: color, size: 17)),
      const SizedBox(width: 12),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 11, fontWeight: FontWeight.w500)),
        Text(value, style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w700, fontSize: 13)),
      ]),
    ]);
  }

  Widget _formView() {
    return Form(
      key: _form,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(18)),
            child: Row(children: [
              Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.request_quote_rounded, color: Colors.white, size: 26)),
              const SizedBox(width: 14),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Permintaan Penawaran', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
                Text('Isi form ini dan tim kami akan segera menghubungi Anda', style: TextStyle(color: Colors.white.withValues(alpha: 0.78), fontSize: 12, height: 1.4)),
              ])),
            ]),
          ),
          const SizedBox(height: 24),
          _sectionLabel('Data Pemohon', Icons.person_rounded),
          const SizedBox(height: 14),
          _tf(controller: _companyCtrl, label: 'Nama Perusahaan / Instansi *', hint: 'PT Contoh Maju', icon: Icons.business_rounded, validator: (v) => (v?.isEmpty ?? true) ? 'Wajib diisi' : null),
          const SizedBox(height: 14),
          _tf(controller: _cpCtrl, label: 'Contact Person *', hint: 'Nama lengkap Anda', icon: Icons.badge_rounded, validator: (v) => (v?.isEmpty ?? true) ? 'Wajib diisi' : null),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(child: _tf(controller: _phoneCtrl, label: 'Nomor HP/WA *', hint: '08xx', icon: Icons.phone_rounded, keyboard: TextInputType.phone, validator: (v) {
              if (v?.isEmpty ?? true) return 'Wajib diisi';
              if ((v?.length ?? 0) < 9) return 'Tidak valid';
              return null;
            })),
            const SizedBox(width: 12),
            Expanded(child: _tf(controller: _emailCtrl, label: 'Email', hint: 'email@domain.com', icon: Icons.email_rounded, keyboard: TextInputType.emailAddress)),
          ]),
          const SizedBox(height: 24),
          _sectionLabel('Detail Kebutuhan', Icons.water_drop_rounded),
          const SizedBox(height: 14),
          _dropdownBusinessType(),
          const SizedBox(height: 14),
          _tf(controller: _locationCtrl, label: 'Lokasi Proyek *', hint: 'Kota, Provinsi', icon: Icons.location_on_rounded, validator: (v) => (v?.isEmpty ?? true) ? 'Wajib diisi' : null),
          const SizedBox(height: 14),
          _tf(controller: _capacityCtrl, label: 'Estimasi Volume Limbah *', hint: 'Contoh: 10 m³/hari atau ±50 orang', icon: Icons.science_rounded, validator: (v) => (v?.isEmpty ?? true) ? 'Wajib diisi' : null),
          const SizedBox(height: 14),
          TextFormField(
            controller: _notesCtrl, maxLines: 4,
            decoration: InputDecoration(
              labelText: 'Catatan Tambahan',
              hintText: 'Informasi tambahan yang relevan (lahan tersedia, kebutuhan khusus, dll.)',
              alignLabelWithHint: true, prefixIcon: const Icon(Icons.notes_rounded, size: 18, color: AppColors.textMuted),
              filled: true, fillColor: AppColors.background,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.divider)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.divider)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
            ),
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.primary.withValues(alpha: 0.2))),
            child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.info_outline_rounded, color: AppColors.primary, size: 18),
              SizedBox(width: 10),
              Expanded(child: Text('Konsultasi dan penawaran ini sepenuhnya gratis tanpa kewajiban apapun. Kami menghargai privasi data Anda.', style: TextStyle(color: AppColors.primary, fontSize: 12, height: 1.5))),
            ]),
          ),
          const SizedBox(height: 24),
          AppButton(label: 'Kirim Permintaan Penawaran', icon: Icons.send_rounded, loading: _sending, onPressed: _submit),
          const SizedBox(height: 12),
          AppButton(label: 'Tanyakan via WhatsApp Langsung', icon: Icons.chat_rounded, style: AppButtonStyle.whatsapp,
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: const Text('Membuka WhatsApp...'), backgroundColor: AppColors.success,
              behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), margin: const EdgeInsets.all(16),
            ))),
          const SizedBox(height: 16),
        ]),
      ),
    );
  }

  Widget _sectionLabel(String title, IconData icon) {
    return Row(children: [
      Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: Colors.white, size: 16)),
      const SizedBox(width: 10),
      Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.textDark)),
    ]);
  }

  Widget _dropdownBusinessType() {
    return DropdownButtonFormField<String>(
      initialValue: _businessType,
      onChanged: (v) => setState(() => _businessType = v),
      decoration: InputDecoration(
        labelText: 'Jenis Usaha / Instansi *',
        prefixIcon: const Icon(Icons.category_rounded, size: 18, color: AppColors.textMuted),
        filled: true, fillColor: AppColors.background,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.divider)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.divider)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary, width: 2)),
      ),
      items: _businessTypes.map((t) => DropdownMenuItem(value: t, child: Text(t, overflow: TextOverflow.ellipsis))).toList(),
      isExpanded: true,
    );
  }

  Widget _tf({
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
