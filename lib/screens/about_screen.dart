import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:teknoganik_hijau_app/core/theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const List<Map<String, dynamic>> _directors = [
    {
      'name': 'Shaharuddin Yusof',
      'title': 'Pengarah 1 · CEO & Founder',
      'img': 'assets/images/ceo-tekno.png',
      'imgAlignment': Alignment(0.9, 0.0), // Focus exactly on his face on the right
      'imgScale': 2.5, // Scale up significantly to crop out the wide green banner
      'bio':
          'Shaharuddin Yusof, seorang lulusan dari Universiti Miami, Florida, Amerika Syarikat dalam bidang Sains Komputer. Beliau mempunyai pengalaman lebih 20 tahun, terutamanya dalam pembangunan produk dan perkhidmatan ICT untuk syarikat Minyak dan Gas. Kepakaran beliau dalam mengembangkan entiti perniagaan, dibantu dengan teknologi online dan sosial media, membolehkan beliau merekayasa banyak strategi pemasaran produk. Dalam bidang pertanian, beliau terlibat dalam penyelidikan dan pembangunan baja bio-teknologi organik, dan merupakan pengasas Teknoganik Hijau Sdn Bhd yang bertanggungjawab dalam penghasilan formulasi PowerGRO.',
    },
    {
      'name': 'Muhamad Habibillah',
      'title': 'Pengarah 2',
      'img': 'assets/images/habil.jpg',
      'imgAlignment': Alignment.center,
      'imgScale': 1.1, // Slight zoom to remove any borders
      'bio':
          'Muhamad Habibillah adalah anak jati Peneroka Felda Serting Hilir, Jempol Negeri Sembilan, lulusan dari Universiti Teknologi Mara, Kuala Pilah dalam jurusan Pengurusan Ladang. Beliau mempunyai pengalaman 12 tahun dalam bidang pertanian terutama dalam pengurusan, perladangan dan pembangunan produk. Antara pencapaian beliau ialah terlibat dalam penyelidikan penghasilan produk PowerGRO. Beliau juga pernah berkhidmat sebagai Penolong Pengurus di Yayasan Pahang (YP Hevea), Trade Wind Plantation (Replanting) Gua Musang Kelantan, Sumber Asia S/b (Ladang Durian) di Raub, dan Leendin Services Sdn Bhd, Alor Gajah Melaka.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          Image.asset('assets/images/logo.png', height: 56,
            errorBuilder: (_, __, ___) => const SizedBox.shrink()),
          const SizedBox(height: 14),

          // Header
          Text('TENTANG KAMI',
            style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
              letterSpacing: 1.5, color: AppTheme.primary)),
          const SizedBox(height: 4),
          Text('Teknologi Hijau Untuk\nMasa Depan Yang Subur',
            style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w800,
              color: AppTheme.forest, height: 1.2)),
          const SizedBox(height: 12),
          Text(
            'Teknoganik Hijau ialah sebuah syarikat yang menggabungkan teknologi dan bahan organik yang mesra alam dan selamat seiring dengan amalan agronomi yang baik dalam memastikan pertanian yang mampan. Dengan penghasilan produk yang inovatif, kami membantu petani menghadapi cabaran, memantapkan prestasi tanaman, dan meningkatkan mutu pertanian negara.',
            style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted, height: 1.6),
            textAlign: TextAlign.justify,
          ),
          const SizedBox(height: 20),

          // Visi card (dark green)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.forest,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [AppTheme.shadowSoft],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(
                    color: AppTheme.amberCta,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.track_changes, size: 17, color: AppTheme.amberCtaFg),
                ),
                const SizedBox(width: 10),
                Text('Visi',
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
              ]),
              const SizedBox(height: 10),
              Text(
                'Mengembangkan potensi produk berjenama PowerGro mengikut peredaran teknologi serta mengeluarkan produk-produk yang berunsurkan mikrob dan foliar dalam menghasilkan produk yang berkualiti dan bermutu tinggi dalam pasaran Malaysia dan luar negara.',
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.white.withOpacity(0.85), height: 1.6),
              ),
            ]),
          ),
          const SizedBox(height: 14),

          // Misi card (primary green)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [AppTheme.shadowSoft],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.explore_outlined, size: 17, color: Colors.white),
                ),
                const SizedBox(width: 10),
                Text('Misi',
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: Colors.white)),
              ]),
              const SizedBox(height: 10),
              Text(
                'Mengembangkan ilmu dan pengetahuan pengguna terhadap baja mikrob organik yang berteknologi tinggi dan memperkenalkan sistem pembajaan secara berjadual dengan khidmat konsultansi yang disediakan oleh syarikat.',
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.white.withOpacity(0.92), height: 1.6),
              ),
            ]),
          ),
          const SizedBox(height: 24),

          // Directors
          Text('Barisan Pengarah',
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.forest)),
          const SizedBox(height: 14),
          ..._directors.map((d) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _DirectorCard(director: d),
          )),
        ],
      ),
    );
  }
}

class _DirectorCard extends StatelessWidget {
  final Map<String, dynamic> director;
  const _DirectorCard({required this.director});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.border.withOpacity(0.6)),
        boxShadow: [AppTheme.shadowCard],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
              Container(
                width: 100, height: 100, // Increased size
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: AppTheme.amberCta,
                  shape: BoxShape.circle,
                ),
                child: ClipOval(
                  child: Transform.scale(
                    scale: director['imgScale'] as double? ?? 1.25,
                    alignment: director['imgAlignment'] as Alignment? ?? Alignment.center,
                    child: Image.asset(
                      director['img'] as String? ?? 'assets/images/ceo.jpg',
                      width: 94, height: 94,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppTheme.secondary,
                        child: Icon(Icons.person, size: 40, color: AppTheme.muted))),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(director['name']!,
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.forest)),
                const SizedBox(height: 4),
                Text(director['title']!,
                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: AppTheme.primary)),
              ])),
            ]),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: AppTheme.border.withOpacity(0.6))),
            ),
            child: Text(director['bio']!,
              style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted, height: 1.6),
              textAlign: TextAlign.justify),
          ),
        ],
      ),
    );
  }
}
