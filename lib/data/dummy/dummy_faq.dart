import '../models/faq_model.dart';

const List<FaqModel> dummyFaq = [
  FaqModel(
    question: 'Apa itu IPAL dan apa fungsinya?',
    answer: 'IPAL (Instalasi Pengolahan Air Limbah) adalah sistem yang dirancang untuk mengolah air limbah dari berbagai aktivitas manusia dan industri agar memenuhi baku mutu lingkungan sebelum dibuang ke badan air. Fungsinya meliputi: menghilangkan zat pencemar organik (BOD, COD), padatan tersuspensi (TSS), patogen, dan zat berbahaya lainnya. Dengan IPAL yang tepat, air limbah yang telah diolah aman untuk lingkungan dan dapat bahkan digunakan kembali untuk keperluan tertentu.',
    category: 'Umum',
  ),
  FaqModel(
    question: 'Berapa harga IPAL untuk rumah atau kantor kecil?',
    answer: 'Harga IPAL untuk skala domestik (rumah, kafe, kantor kecil) dengan kapasitas 3.5–5 m³/hari dimulai dari Rp 18.500.000 hingga Rp 25.000.000. Harga sudah termasuk unit IPAL, pengiriman ke Jabodetabek, dan jasa instalasi. Untuk lokasi di luar Jabodetabek, biaya transportasi ditambahkan sesuai jarak. Kami juga menyediakan opsi cicilan dan leasing melalui mitra keuangan.',
    category: 'Harga',
  ),
  FaqModel(
    question: 'Berapa lama proses instalasi IPAL?',
    answer: 'Durasi instalasi IPAL bervariasi tergantung kapasitas dan kompleksitas proyek:\n• IPAL kecil (3.5–5 m³): 1–2 hari\n• IPAL menengah (10–20 m³): 3–7 hari\n• IPAL besar (30–50 m³): 2–4 minggu\n• IPAL enterprise (80+ m³): 1–3 bulan\n\nWaktu tersebut belum termasuk pekerjaan sipil (civil work) yang mungkin diperlukan.',
    category: 'Instalasi',
  ),
  FaqModel(
    question: 'Apakah IPAL memerlukan perawatan rutin?',
    answer: 'Ya, IPAL memerlukan perawatan rutin agar performa optimal terjaga. Perawatan yang diperlukan meliputi:\n• Harian: Cek blower, pompa, dan level air (±15 menit)\n• Mingguan: Pembersihan screen & bak ekualisasi\n• Bulanan: Pemeriksaan media filter & parameter air\n• Tahunan: Overhaul blower & pompa, penggantian media filter jika perlu\n\nKami menyediakan paket maintenance contract dengan kunjungan rutin dan respon darurat 24/7.',
    category: 'Maintenance',
  ),
  FaqModel(
    question: 'Apakah produk bisa dikustomisasi sesuai kebutuhan spesifik?',
    answer: 'Ya, Ositech menyediakan layanan Custom Project untuk kebutuhan spesifik. Tim engineer kami dapat merancang IPAL dengan kapasitas, teknologi proses, dan material sesuai kebutuhan unik Anda. Kami berpengalaman dalam menangani proyek dari berbagai sektor dengan karakteristik limbah yang berbeda-beda, termasuk limbah tekstil, makanan-minuman, farmasi, dan proyek pemerintah skala besar.',
    category: 'Produk',
  ),
  FaqModel(
    question: 'Apakah IPAL Ositech sudah memiliki sertifikasi resmi?',
    answer: 'Ya, seluruh produk dan layanan Ositech telah bersertifikat:\n• ISO 9001:2015 — Sistem Manajemen Mutu\n• ISO 14001:2015 — Sistem Manajemen Lingkungan\n• SNI — Standar Nasional Indonesia\n• TKDN — Tingkat Komponen Dalam Negeri ≥40%\n\nSetiap proyek yang kami kerjakan juga dapat kami bantu dalam proses permohonan izin lingkungan (SPPL/UKL-UPL) kepada KLHK.',
    category: 'Sertifikasi',
  ),
  FaqModel(
    question: 'Bagaimana proses pengajuan penawaran harga (quotation)?',
    answer: 'Proses pengajuan penawaran sangat mudah:\n1. Isi formulir Request for Quotation (RFQ) di menu Penawaran Harga\n2. Tim kami akan menghubungi Anda dalam 1×24 jam kerja\n3. Dilakukan survei lokasi (gratis untuk area Jabodetabek)\n4. Kami kirimkan proposal teknis & penawaran harga detail\n5. Negosiasi & penandatanganan kontrak\n\nKonsultasi awal selalu gratis tanpa kewajiban apapun.',
    category: 'Pembelian',
  ),
  FaqModel(
    question: 'Berapa lama garansi produk IPAL Ositech?',
    answer: 'Ositech memberikan garansi komprehensif:\n• Garansi unit IPAL: 2–3 tahun (tergantung tipe produk)\n• Garansi spare part utama: 1–2 tahun\n• Garansi instalasi & workmanship: 1 tahun\n• Garansi performa (efisiensi pengolahan): sesuai kontrak\n\nGaransi berlaku selama instalasi dilakukan oleh teknisi Ositech dan perawatan rutin dilaksanakan sesuai panduan yang diberikan.',
    category: 'Garansi',
  ),
  FaqModel(
    question: 'Apakah Ositech melayani seluruh Indonesia?',
    answer: 'Ya, Ositech melayani seluruh wilayah Indonesia. Kami memiliki tim yang telah menyelesaikan proyek di 34 provinsi. Untuk area Jabodetabek & Jawa Barat, kami dapat merespons lebih cepat dengan tim lokal. Untuk daerah lain, kami koordinasikan dengan mitra instalasi terlatih kami di seluruh Indonesia.',
    category: 'Umum',
  ),
  FaqModel(
    question: 'Apa perbedaan IPAL biofilter, MBR, dan SBR?',
    answer: 'Ketiga teknologi ini adalah metode pengolahan air limbah dengan karakteristik berbeda:\n\n• Biofilter (Anaerob-Aerob): Teknologi paling umum, hemat energi, cocok untuk skala kecil-menengah, biaya operasional rendah.\n\n• MBR (Membrane Bioreactor): Menggunakan membran mikro/ultrafiltrasi, menghasilkan effluent kualitas sangat tinggi, cocok untuk reuse air, biaya lebih tinggi.\n\n• SBR (Sequencing Batch Reactor): Proses batch fleksibel, cocok untuk aliran limbah tidak konsisten, membutuhkan kontrol otomatis yang lebih kompleks.\n\nTim kami akan merekomendasikan teknologi terbaik sesuai jenis limbah, kapasitas, dan anggaran Anda.',
    category: 'Teknis',
  ),
  FaqModel(
    question: 'Berapa biaya operasional IPAL per bulan?',
    answer: 'Biaya operasional IPAL sangat bervariasi tergantung kapasitas dan teknologi:\n• IPAL kecil (3.5–5 m³): Rp 150.000–300.000/bulan (listrik + reagen)\n• IPAL menengah (10–20 m³): Rp 500.000–1.500.000/bulan\n• IPAL besar (30–50 m³): Rp 1.500.000–5.000.000/bulan\n• IPAL enterprise (80+ m³): Rp 5.000.000–15.000.000/bulan\n\nBiaya belum termasuk jasa operator dan maintenance contract.',
    category: 'Harga',
  ),
  FaqModel(
    question: 'Apakah ada risiko pencemaran bau dari IPAL?',
    answer: 'IPAL Ositech dirancang dengan sistem pengendalian bau (odor control) yang komprehensif. Dengan teknologi biofilter anaerob-aerob yang tepat dan operasional yang benar, bau tidak akan menjadi masalah. Kami menggunakan sistem tutup tertutup rapat pada tangki anaerob dan dilengkapi bio-scrubber untuk proyek skala besar. Selama IPAL dirawat sesuai panduan, risiko bau sangat minimal.',
    category: 'Teknis',
  ),
];
