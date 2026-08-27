import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:teknoganik_hijau_app/core/theme.dart';
import 'package:teknoganik_hijau_app/core/constants.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _heroSlide = 0;
  Timer? _heroTimer;

  static const _heroImages = [
    'assets/images/scenic-3.jpg',
    'assets/images/scenic-1.jpg',
    'assets/images/scenic-2.jpg',
  ];

  static const _allImages = [
    'assets/images/blog-npk.jpg',
    'assets/images/blog-padi-gagal.jpg',
    'assets/images/blog-buah-sawit.jpg',
    'assets/images/blog-insect.jpg',
    'assets/images/blog-root.jpg',
  ];

  @override
  void initState() {
    super.initState();
    _heroTimer = Timer.periodic(const Duration(milliseconds: 4200), (_) {
      if (mounted) setState(() => _heroSlide = (_heroSlide + 1) % _heroImages.length);
    });
  }

  @override
  void dispose() {
    _heroTimer?.cancel();
    super.dispose();
  }

  Future<void> _launch(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHero(),
          const SizedBox(height: 24),
          _buildTrustBadges(),
          const SizedBox(height: 24),
          _buildAboutTeaser(),
          const SizedBox(height: 24),
          _buildPowerGroBanner(),
          const SizedBox(height: 24),
          _buildServicesPreview(),
          const SizedBox(height: 24),
          _buildContactCTA(),
          const SizedBox(height: 24),
          _buildStats(),
          const SizedBox(height: 24),
          _buildAgentSignup(),
          const SizedBox(height: 24),
          _buildProjectsCarousel(),
          const SizedBox(height: 24),
          _buildTestimonials(),
          const SizedBox(height: 24),
          _buildBlogPreview(),
          const SizedBox(height: 24),
          _buildFooter(),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  // ─── HERO ────────────────────────────────────────────────────────────────────

  Widget _buildHero() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: SizedBox(
          height: 440,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ..._heroImages.asMap().entries.map((e) => AnimatedOpacity(
                opacity: _heroSlide == e.key ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 1000),
                child: Image.asset(e.value, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(color: AppTheme.forest.withOpacity(0.4))),
              )),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppTheme.forest.withOpacity(0.08),
                        AppTheme.forest.withOpacity(0.50),
                        AppTheme.forest.withOpacity(0.95),
                      ],
                      stops: const [0, 0.45, 1],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0, right: 0, bottom: 0,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _glassBadge(
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Image.asset('assets/images/logo.png', height: 18, width: 18,
                            errorBuilder: (_, __, ___) =>
                              const Icon(Icons.eco, size: 11, color: Colors.white)),
                          const SizedBox(width: 5),
                          Text('TEKNOGANIK HIJAU',
                            style: GoogleFonts.poppins(color: Colors.white, fontSize: 9,
                              fontWeight: FontWeight.w700, letterSpacing: 1.5)),
                        ]),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Inovasi Agrikultur\nMasa Depan',
                        style: GoogleFonts.poppins(color: Colors.white, fontSize: 28,
                          fontWeight: FontWeight.w800, height: 1.2),
                      ),
                      const SizedBox(height: 8),
                      Text('Pemangkin Produktiviti Tanaman',
                        style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.85), fontSize: 13)),
                      const SizedBox(height: 16),
                      Row(children: [
                        Expanded(
                          child: _amberRoundedBtn(
                            label: 'Hubungi Kami',
                            icon: Icons.chevron_right,
                            onTap: () => _launch(kWaUrl),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _glassBadge(
                          onTap: () {},
                          child: Text('Servis',
                            style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
                        ),
                      ]),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: _heroImages.asMap().entries.map((e) =>
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            width: _heroSlide == e.key ? 24 : 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: _heroSlide == e.key ? AppTheme.amberCta : Colors.white.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(100),
                            ),
                          ),
                        ).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _glassBadge({required Widget child, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: Colors.white.withOpacity(0.3)),
        ),
        child: child,
      ),
    );
  }

  Widget _amberRoundedBtn({required String label, IconData? icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: AppTheme.amberCta,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(label, style: GoogleFonts.poppins(
            color: AppTheme.amberCtaFg, fontWeight: FontWeight.w700, fontSize: 13)),
          if (icon != null) ...[
            const SizedBox(width: 2),
            Icon(icon, size: 16, color: AppTheme.amberCtaFg),
          ],
        ]),
      ),
    );
  }

  // ─── TRUST BADGES ────────────────────────────────────────────────────────────

  Widget _buildTrustBadges() {
    const badges = [
      {'icon': Icons.shield_outlined, 'title': 'Selamat & Organik', 'desc': 'Mesra alam, bebas kimia'},
      {'icon': Icons.flag_outlined, 'title': 'Buatan Malaysia', 'desc': 'Kebanggaan tempatan'},
      {'icon': Icons.verified_outlined, 'title': 'Kelulusan SIRIM', 'desc': 'Piawaian kualiti diiktiraf'},
      {'icon': Icons.spa_outlined, 'title': 'Tanaman Subur', 'desc': 'Formula unik & berkualiti'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.25,
        children: badges.map((b) => _card(
          radius: 16,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 34, height: 34,
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(b['icon'] as IconData, color: AppTheme.primary, size: 17),
                ),
                const SizedBox(height: 7),
                Text(b['title'] as String,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 11, color: AppTheme.forest)),
                Text(b['desc'] as String,
                  style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted, height: 1.3), maxLines: 2),
              ],
            ),
          ),
        )).toList(),
      ),
    );
  }

  // ─── ABOUT TEASER ────────────────────────────────────────────────────────────

  Widget _buildAboutTeaser() {
    const services = [
      'Menyediakan perkhidmatan drone',
      'Menyediakan servis pembajaan',
      'Pembangunan tanah terbiar',
      'Servis semburan Padi & Sawit (Melaka & Johor)',
      'Sesi konsultasi berkaitan tanaman',
      'Menghasilkan dan membekalkan baja',
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.forest,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [AppTheme.shadowSoft],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('TENTANG KAMI',
              style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700,
                letterSpacing: 1.5, color: AppTheme.amberCta)),
            const SizedBox(height: 6),
            Text('Teknologi Hijau untuk Masa Depan Subur',
              style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w800,
                color: Colors.white, height: 1.2)),
            const SizedBox(height: 12),
            Text(
              'Teknoganik Hijau ialah sebuah syarikat yang menggabungkan teknologi dan bahan organik yang mesra alam dan selamat seiring dengan amalan agronomi yang baik dalam memastikan pertanian yang mampan.',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.white.withOpacity(0.85), height: 1.6),
            ),
            const SizedBox(height: 14),
            ...services.map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  margin: const EdgeInsets.only(top: 2),
                  width: 16, height: 16,
                  decoration: BoxDecoration(
                    color: AppTheme.amberCta,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, size: 10, color: AppTheme.amberCtaFg),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(s,
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.white, height: 1.4))),
              ]),
            )),
            const SizedBox(height: 16),
            // Directors row
            Row(children: [
              _directorAvatar(
                img: 'assets/images/ceo-tekno.png',
                imgAlignment: Alignment.centerRight,
                name: 'En. Shaharudin Yusof',
                role: 'CEO & Founder',
              ),
              const SizedBox(width: 10),
              _directorAvatar(
                img: 'assets/images/habil.jpg',
                name: 'Muhamad Habibillah',
                role: 'Pengarah 2',
              ),
            ]),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => Scaffold(
                  backgroundColor: AppTheme.background,
                  appBar: AppBar(
                    backgroundColor: AppTheme.forest,
                    foregroundColor: Colors.white,
                    title: Text('Tentang Kami',
                      style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
                    elevation: 0,
                  ),
                  body: const AboutScreen(),
                ))),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                decoration: BoxDecoration(
                  color: AppTheme.amberCta,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('Tentang Kami',
                    style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.amberCtaFg)),
                  const SizedBox(width: 2),
                  Icon(Icons.chevron_right, size: 14, color: AppTheme.amberCtaFg),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── POWERGRO BANNER ─────────────────────────────────────────────────────────

  Widget _buildPowerGroBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppTheme.primary.withOpacity(0.1),
              AppTheme.background,
              AppTheme.amberCta.withOpacity(0.15),
            ],
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppTheme.primary.withOpacity(0.2)),
          boxShadow: [AppTheme.shadowCard],
        ),
        child: Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('POWERGRO',
              style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
                letterSpacing: 1.5, color: AppTheme.primary)),
            const SizedBox(height: 4),
            Text('Baja No.1 di Malaysia yang dipercayai ramai',
              style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.forest)),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.forest,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('Lihat Produk',
                    style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                  const SizedBox(width: 2),
                  const Icon(Icons.chevron_right, size: 14, color: Colors.white),
                ]),
              ),
            ),
          ])),
          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset('assets/images/produk-horizontal.png',
              width: 110, height: 110, fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Image.asset('assets/images/product-bottle.jpg',
                width: 90, height: 110, fit: BoxFit.cover,
                errorBuilder: (_, __, ___2) => Container(
                  width: 90, height: 110,
                  decoration: BoxDecoration(
                    color: AppTheme.secondary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.shopping_bag, color: AppTheme.primary, size: 40),
                ))),
          ),
        ]),
      ),
    );
  }

  // ─── SERVICES PREVIEW ────────────────────────────────────────────────────────

  Widget _buildServicesPreview() {
    const services = [
      {
        'icon': Icons.flight_takeoff,
        'title': 'Perkhidmatan drone bagi kawasan ladang',
        'desc': 'Pengusaha tanaman sawit & padi yang ingin mempertingkatkan hasil serta memastikan penggunaan sumber secara optimum.',
        'img': 'assets/images/hero-drone.jpg',
      },
      {
        'icon': Icons.park,
        'title': 'Konsultasi Tanaman Durian & Pisang',
        'desc': 'Petani baru & berpengalaman yang ingin memulakan atau meningkatkan pengeluaran tanaman durian atau pisang.',
        'img': 'assets/images/hero-durian.jpg',
      },
      {
        'icon': Icons.grass,
        'title': 'Pembangunan Tanah Terbiar',
        'desc': 'Pemilik tanah terbiar sekitar Melaka yang ingin merangsang pertumbuhan ekonomi dengan membangunkan sektor penanaman secara mampan.',
        'img': 'assets/images/service-land.jpg',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Servis Kami',
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.forest)),
          const SizedBox(height: 2),
          Text('Perkhidmatan pertanian moden & organik',
            style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted)),
          const SizedBox(height: 14),
          ...services.map((s) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _card(
              radius: 20,
              child: Column(children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  child: SizedBox(
                    height: 128,
                    width: double.infinity,
                    child: Stack(fit: StackFit.expand, children: [
                      Image.asset(s['img'] as String, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(color: AppTheme.secondary)),
                      Positioned(
                        top: 10, left: 10,
                        child: Container(
                          width: 36, height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.95),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [AppTheme.shadowCard],
                          ),
                          child: Icon(s['icon'] as IconData, color: AppTheme.primary, size: 18),
                        ),
                      ),
                    ]),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(s['title'] as String,
                      style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.forest)),
                    const SizedBox(height: 4),
                    Text(s['desc'] as String,
                      style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.muted, height: 1.5)),
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: () {},
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Text('Lebih Lanjut',
                          style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                        Icon(Icons.chevron_right, size: 14, color: AppTheme.primary),
                      ]),
                    ),
                  ]),
                ),
              ]),
            ),
          )),
        ],
      ),
    );
  }

  // ─── CONTACT CTA ─────────────────────────────────────────────────────────────

  Widget _buildContactCTA() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.amberCta,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [AppTheme.shadowSoft],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('KONSULTASI',
              style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
                letterSpacing: 1.5, color: AppTheme.amberCtaFg.withOpacity(0.7))),
            const SizedBox(height: 4),
            Text('Perlukan Konsultasi Dari Kami?',
              style: GoogleFonts.poppins(fontSize: 19, fontWeight: FontWeight.w800, color: AppTheme.amberCtaFg)),
            const SizedBox(height: 4),
            Text('Pasukan kami sedia membantu anda.',
              style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.amberCtaFg.withOpacity(0.75))),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: () => _launch(kWaUrl),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.forest,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('Hubungi Sekarang',
                    style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                  const SizedBox(width: 4),
                  const Icon(Icons.chevron_right, size: 14, color: Colors.white),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── STATS ───────────────────────────────────────────────────────────────────

  Widget _buildStats() {
    const stats = [
      {'n': '50+', 'label': 'Berkhidmat Bersama'},
      {'n': '100+', 'label': 'Projek Disiapkan'},
      {'n': '20+', 'label': 'Pencapaian Terbaik'},
      {'n': '900+', 'label': 'Review Pengguna'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 2.2,
        children: stats.map((s) => _card(
          radius: 16,
          child: Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(s['n']!,
                style: GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.w800, color: AppTheme.primary)),
              Text(s['label']!,
                style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w600, color: AppTheme.muted),
                textAlign: TextAlign.center),
            ]),
          ),
        )).toList(),
      ),
    );
  }

  // ─── AGENT SIGNUP ────────────────────────────────────────────────────────────

  Widget _buildAgentSignup() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: _card(
        radius: 24,
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('PELUANG PERNIAGAAN',
            style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
              letterSpacing: 1.5, color: AppTheme.primary)),
          const SizedBox(height: 4),
          Text('Ingin Menjadi Agen?',
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.forest)),
          Text('Isi maklumat di bawah.',
            style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted)),
          const SizedBox(height: 14),
          _roundedInput(hint: 'Nama'),
          const SizedBox(height: 10),
          _roundedInput(hint: 'Nombor Telefon', inputType: TextInputType.phone),
          const SizedBox(height: 10),
          _roundedInput(hint: 'Mesej', maxLines: 3),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: () => _launch(kWaUrl),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text('Daftar Agen',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  // ─── PROJECTS CAROUSEL ───────────────────────────────────────────────────────

  Widget _buildProjectsCarousel() {
    const projects = [
      {'t': 'Semburan Drone Ladang Sawit – Melaka & Johor', 'img': 'assets/images/hero-drone.jpg'},
      {'t': 'Operasi Drone Pertanian Moden', 'img': 'assets/images/service-drone2.jpg'},
      {'t': 'Ladang Sawit Produktif Bersama PowerGRO', 'img': 'assets/images/project-sawit1.jpg'},
      {'t': 'Pembangunan Tanah Terbiar Menjadi Ladang Aktif', 'img': 'assets/images/service-land.jpg'},
      {'t': 'Konsultasi Tanaman Durian & Pisang', 'img': 'assets/images/project-durian-pisang.jpg'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(children: [
            Text('Projek Kami',
              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.forest)),
            const Spacer(),
            Text('Geser →', style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted)),
          ]),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 180,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: projects.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) => _card(
              radius: 16,
              child: SizedBox(
                width: 200,
                child: Column(children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.asset(projects[i]['img']!, height: 120, width: 200, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(height: 120, color: AppTheme.secondary)),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(projects[i]['t']!,
                      style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700,
                        color: AppTheme.forest, height: 1.3),
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── TESTIMONIALS ────────────────────────────────────────────────────────────

  Widget _buildTestimonials() {
    const testimonials = [
      {'name': 'Ali', 'role': 'Petani Durian',
        'q': 'Saya baru mula menanam durian dan pisang, dan perkhidmatan konsultasi yang diberikan sangat membantu untuk saya sebagai petani baru.'},
      {'name': 'Siti', 'role': 'Pengusaha Ladang Pisang',
        'q': 'Saya tidak tahu cara memulakan ladang, tetapi selepas menggunakan khidmat tanaman yang ditawarkan, semuanya jadi lebih mudah.'},
      {'name': 'Razak', 'role': 'Pengusaha Padi',
        'q': 'Penggunaan drone untuk memantau ladang padi saya adalah langkah yang tepat. Hasil meningkat dan kos berkurang.'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text('Testimoni Pengguna',
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.forest)),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 180,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: testimonials.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) {
              final t = testimonials[i];
              return _card(
                radius: 16,
                padding: const EdgeInsets.all(14),
                child: SizedBox(
                  width: 270,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: List.generate(5, (_) =>
                      Icon(Icons.star, size: 13, color: AppTheme.amberCta))),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Text('"${t['q']}"',
                        style: GoogleFonts.poppins(fontSize: 12, color: Colors.black87, height: 1.5),
                        overflow: TextOverflow.fade),
                    ),
                    const SizedBox(height: 10),
                    Row(children: [
                      Container(
                        width: 34, height: 34,
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Center(child: Text(t['name']![0],
                          style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.primary))),
                      ),
                      const SizedBox(width: 8),
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(t['name']!,
                          style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.forest)),
                        Text(t['role']!,
                          style: GoogleFonts.poppins(fontSize: 9, color: AppTheme.muted)),
                      ]),
                    ]),
                  ]),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ─── BLOG PREVIEW ────────────────────────────────────────────────────────────

  Widget _buildBlogPreview() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(children: [
            Text('Aktiviti Terkini',
              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.forest)),
            const Spacer(),
            Text('Semua →',
              style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.primary)),
          ]),
          const SizedBox(height: 12),
          ...kBlogPosts.take(5).toList().asMap().entries.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _card(
              radius: 16,
              padding: const EdgeInsets.all(12),
              child: Row(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(e.value['img'] ?? _allImages[e.key % _allImages.length],
                    width: 64, height: 64, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 64, height: 64, color: AppTheme.secondary)),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(e.value['title']!,
                    style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700,
                      color: AppTheme.forest, height: 1.3),
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Text('${e.value['date']} · admin',
                    style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted)),
                ])),
              ]),
            ),
          )),
        ],
      ),
    );
  }

  // ─── FOOTER ──────────────────────────────────────────────────────────────────

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.forest,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [AppTheme.shadowSoft],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Teknoganik Hijau Sdn. Bhd.',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 14, color: Colors.white)),
            const SizedBox(height: 6),
            Text(
              '(202001012935 / 1369255-P) — Menggabungkan teknologi dan bahan organik bagi menghasilkan produk yang mesra alam serta selamat digunakan.',
              style: GoogleFonts.poppins(fontSize: 11, color: Colors.white.withOpacity(0.7), height: 1.5),
            ),
            const SizedBox(height: 14),
            ...kOffices.map((o) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.07),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(o['name'] as String,
                  style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.amberCta)),
                const SizedBox(height: 4),
                Text(o['address'] as String,
                  style: GoogleFonts.poppins(fontSize: 10, color: Colors.white.withOpacity(0.65), height: 1.4)),
                const SizedBox(height: 4),
                Text((o['phones'] as List).join(' · '),
                  style: GoogleFonts.poppins(fontSize: 10, color: Colors.white, fontWeight: FontWeight.w600)),
              ]),
            )),
            const SizedBox(height: 12),
            Row(children: [
              _FooterSocialBtn(
                icon: Icons.facebook,
                onTap: () => _launch('https://www.facebook.com/teknoganikhijau'),
              ),
              const SizedBox(width: 8),
              _FooterSocialBtn(
                icon: Icons.ondemand_video,
                onTap: () => _launch('https://www.youtube.com/@teknoganikhijau'),
              ),
              const SizedBox(width: 8),
              _FooterSocialBtn(
                icon: Icons.shopping_bag,
                onTap: () => _launch('https://teknoganikhijau.com/shop'),
              ),
            ]),
            const SizedBox(height: 14),
            Text('© 2025 Teknoganik Hijau Sdn. Bhd. | 202001012935 (1369255-P)',
              style: GoogleFonts.poppins(fontSize: 9, color: Colors.white.withOpacity(0.5))),
          ],
        ),
      ),
    );
  }

  // ─── HELPERS ─────────────────────────────────────────────────────────────────

  Widget _card({required Widget child, double radius = 16, EdgeInsets? padding}) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppTheme.border.withOpacity(0.6)),
        boxShadow: [AppTheme.shadowCard],
      ),
      child: padding != null ? Padding(padding: padding, child: child) : child,
    );
  }

  Widget _directorAvatar({required String img, required String name, required String role, Alignment imgAlignment = Alignment.center}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(children: [
          // Amber ring + clipped photo
          Container(
            width: 48, height: 48,
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              color: Color(0xFFF59E0B), // amberCta
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: Transform.scale(
                scale: 1.25,
                child: Image.asset(img,
                  width: 44, height: 44,
                  fit: BoxFit.cover,
                  alignment: imgAlignment,
                  errorBuilder: (_, __, ___) => Container(
                    color: const Color(0xFF1B4332),
                    child: const Icon(Icons.person, color: Colors.white54, size: 22))),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name,
              style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 10,
                color: Colors.white),
              maxLines: 2, overflow: TextOverflow.ellipsis),
            Text(role,
              style: GoogleFonts.poppins(fontSize: 9, color: Colors.white.withOpacity(0.65))),
          ])),
        ]),
      ),
    );
  }

  Widget _roundedInput({required String hint, int maxLines = 1, TextInputType? inputType}) {
    return TextField(
      maxLines: maxLines,
      keyboardType: inputType,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.poppins(color: AppTheme.muted, fontSize: 13),
        filled: true,
        fillColor: AppTheme.background,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppTheme.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppTheme.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppTheme.primary, width: 2),
        ),
      ),
    );
  }
}

class _FooterSocialBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _FooterSocialBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 16, color: Colors.white),
      ),
    );
  }
}
