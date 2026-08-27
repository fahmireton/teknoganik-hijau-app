import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:teknoganik_hijau_app/core/theme.dart';
import 'package:teknoganik_hijau_app/core/constants.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  static const _services = [
    {
      'icon': Icons.flight_takeoff,
      'title': 'Perkhidmatan Drone bagi Kawasan Ladang',
      'img': 'assets/images/hero-drone.jpg',
      'body':
          'Pengusaha tanaman sawit dan padi yang ingin mempertingkatkan hasil serta memastikan kadar penggunaan sumber secara optimum dan lebih efisien perlu mengambil pendekatan yang holistik dan berdasarkan amalan pertanian moden serta teknologi. Dengan langkah-langkah ini, pengusaha bukan sahaja dapat meningkatkan hasil, tetapi juga menyumbang kepada kelestarian alam sekitar. Servis semburan drone meliputi kawasan Melaka dan Johor.',
    },
    {
      'icon': Icons.park,
      'title': 'Sesi Konsultasi Tanaman Durian & Pisang',
      'img': 'assets/images/hero-durian.jpg',
      'body':
          'Sesi konsultasi bagi petani berpengalaman serta petani baru yang ingin memulakan atau meningkatkan pengeluaran tanaman durian atau pisang. Panduan teknikal, strategi pengurusan ladang berkesan, dan sesi latihan asas hingga lanjutan diberikan untuk meningkatkan hasil dan efisien serta mengurangkan risiko.',
    },
    {
      'icon': Icons.grass,
      'title': 'Pembangunan Tanah Terbiar',
      'img': 'assets/images/service-land.jpg',
      'body':
          'Pemilik tanah terbiar sekitar Melaka yang ingin merangsang pertumbuhan ekonomi dengan membangunkan sektor penanaman secara kecilan serta menerapkan amalan pertanian mampan. Tanah terbiar diubah menjadi produktif tanpa merosakkan ekosistem semula jadi, malah meningkatkan kualiti tanah dan biodiversiti.',
    },
    {
      'icon': Icons.science_outlined,
      'title': 'Menghasilkan dan Membekalkan Baja Organik',
      'img': 'assets/images/product-bottle.jpg',
      'body':
          'Pengusaha tanaman yang ingin mengekalkan pertanian mampan serta menggalakkan penghasilan kualiti tanaman tinggi dengan mengamalkan baja organik mikrob PowerGRO. Baja mikrob membaiki kesuburan tanah, meningkatkan kesihatan tanaman, dan mengurangkan kebergantungan kepada baja kimia. Produk telah mendapat kelulusan SIRIM.',
    },
  ];

  Future<void> _launchWa() async =>
      launchUrl(Uri.parse(kWaUrl), mode: LaunchMode.externalApplication);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page header
          Text('SERVIS KAMI',
            style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
              letterSpacing: 1.5, color: AppTheme.primary)),
          const SizedBox(height: 4),
          Text('Perkhidmatan Pertanian Moden & Organik',
            style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.forest)),
          const SizedBox(height: 6),
          Text('Empat perkhidmatan utama untuk pengusaha ladang & petani di Malaysia.',
            style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted)),
          const SizedBox(height: 20),

          // Service cards
          ..._services.map((s) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _ServiceCard(
              icon: s['icon'] as IconData,
              title: s['title'] as String,
              img: s['img'] as String,
              body: s['body'] as String,
              onContact: _launchWa,
            ),
          )),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String img;
  final String body;
  final VoidCallback onContact;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.img,
    required this.body,
    required this.onContact,
  });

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
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: SizedBox(
              height: 160,
              child: Stack(fit: StackFit.expand, children: [
                Image.asset(img, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(color: AppTheme.secondary)),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, AppTheme.forest.withOpacity(0.4)],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 10, left: 12,
                  child: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [AppTheme.shadowCard],
                    ),
                    child: Icon(icon, color: AppTheme.primary, size: 20),
                  ),
                ),
              ]),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w800,
                    color: AppTheme.forest, height: 1.3)),
                const SizedBox(height: 8),
                Text(body,
                  style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted, height: 1.6),
                  textAlign: TextAlign.justify),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: onContact,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppTheme.primary,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text('Hubungi Kami',
                        style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                      const SizedBox(width: 4),
                      const Icon(Icons.chevron_right, size: 14, color: Colors.white),
                    ]),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
