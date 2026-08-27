import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:teknoganik_hijau_app/core/theme.dart';
import 'package:teknoganik_hijau_app/core/constants.dart';

class BlogScreen extends StatelessWidget {
  const BlogScreen({super.key});

  static const _fallback = [
    'assets/images/hero-drone.jpg',
    'assets/images/hero-durian.jpg',
    'assets/images/hero-palm.jpg',
    'assets/images/product-bottle.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text('AKTIVITI',
            style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
              letterSpacing: 1.5, color: AppTheme.primary)),
          const SizedBox(height: 4),
          Text('Blog & Panduan Pertanian',
            style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.forest)),
          const SizedBox(height: 4),
          Text('Tips, panduan dan cerita jayanya petani PowerGRO.',
            style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted)),
          const SizedBox(height: 20),

          // Featured article
          _FeaturedCard(
            post: kBlogPosts[0],
            img: kBlogPosts[0]['img'] ?? _fallback[0],
          ),
          const SizedBox(height: 14),

          // Article list
          ...kBlogPosts.skip(1).toList().asMap().entries.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _ArticleCard(
              post: e.value,
              img: e.value['img'] ?? _fallback[(e.key + 1) % _fallback.length],
            ),
          )),
        ],
      ),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final Map<String, String> post;
  final String img;
  const _FeaturedCard({required this.post, required this.img});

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: Image.asset(img, height: 176, width: double.infinity, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(height: 176, color: AppTheme.secondary)),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text('TERKINI',
                    style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                ),
                const SizedBox(height: 8),
                Text(post['title']!,
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w800,
                    color: AppTheme.forest, height: 1.3)),
                const SizedBox(height: 8),
                Row(children: [
                  Icon(Icons.calendar_today_outlined, size: 11, color: AppTheme.muted),
                  const SizedBox(width: 4),
                  Text(post['date']!, style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted)),
                  const SizedBox(width: 10),
                  Icon(Icons.person_outline, size: 11, color: AppTheme.muted),
                  const SizedBox(width: 4),
                  Text('admin', style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted)),
                ]),
                const SizedBox(height: 10),
                Row(children: [
                  Text('Read More',
                    style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                  Icon(Icons.chevron_right, size: 14, color: AppTheme.primary),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  final Map<String, String> post;
  final String img;
  const _ArticleCard({required this.post, required this.img});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border.withOpacity(0.6)),
        boxShadow: [AppTheme.shadowCard],
      ),
      child: Row(children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(img, width: 80, height: 80, fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(width: 80, height: 80, color: AppTheme.secondary)),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(post['title']!,
            style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700,
              color: AppTheme.forest, height: 1.3),
            maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 5),
          Row(children: [
            Text(post['date']!, style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted)),
            Text(' · admin', style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted)),
          ]),
          const SizedBox(height: 5),
          Text('Read More →',
            style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700, color: AppTheme.primary)),
        ])),
      ]),
    );
  }
}
