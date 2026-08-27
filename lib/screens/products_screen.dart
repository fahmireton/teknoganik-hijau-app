import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:teknoganik_hijau_app/core/theme.dart';
import 'package:teknoganik_hijau_app/core/constants.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String _tab = 'komuniti';

  final _tabs = const [
    ('komuniti', 'Kongsi Produk'),
    ('ejen', 'Ejen'),
    ('testimoni', 'Testimoni'),
    ('faq', 'FAQ'),
  ];

  // Community posts live in screen state so they persist while the app runs
  final List<_CommunityPost> _posts = [
    _CommunityPost(
      name: 'Encik Ramli',
      cropTag: 'Durian',
      product: 'PG-Microb PowerGRO',
      rating: 5,
      text: 'Alhamdulillah, hasil durian saya meningkat 30% selepas guna PowerGRO selama 2 musim. Sangat puas hati! Buah lebih lebat dan isi lebih tebal dari sebelum.',
      date: '10 Jul 2026',
      likes: 24,
      assetImage: 'assets/images/hero-durian.jpg',
    ),
    _CommunityPost(
      name: 'Puan Siti',
      cropTag: 'Padi',
      product: 'Baja AtoZ',
      rating: 5,
      text: 'Baja PowerGRO memang berkesan untuk sawah padi saya. Tanah jadi lebih subur dan hasil padi bertambah banyak. Saya dah guna 3 musim berturut-turut.',
      date: '8 Jul 2026',
      likes: 18,
      assetImage: 'assets/images/blog-padi.jpg',
    ),
    _CommunityPost(
      name: 'Ah Keong',
      cropTag: 'Sayur-sayuran',
      product: 'PG-Microb PowerGRO',
      rating: 4,
      text: 'Guna PG-Microb untuk ladang sayur saya. Dalam masa 3 minggu sudah nampak perbezaan yang sangat ketara. Daun lebih hijau, akar lebih kuat.',
      date: '5 Jul 2026',
      likes: 11,
      assetImage: 'assets/images/mesra-alam.jpg',
    ),
    _CommunityPost(
      name: 'Encik Faizal',
      cropTag: 'Sawit',
      product: 'Combo Attack Organic Pesticide',
      rating: 5,
      text: 'Selepas pakai Combo Attack, masalah perosak kat ladang sawit saya dah berkurangan 80%. Produk mesra alam, tapi berkesan sangat. Highly recommended!',
      date: '2 Jul 2026',
      likes: 31,
      assetImage: 'assets/images/project-sawit1.jpg',
    ),
    _CommunityPost(
      name: 'Cik Haslinda',
      cropTag: 'Pisang',
      product: 'MistGRO Booster',
      rating: 5,
      text: 'MistGRO Booster membantu pokok pisang saya berbuah lebih cepat. Dari segi saiz buah pun jauh lebih besar berbanding sebelum guna produk ni.',
      date: '28 Jun 2026',
      likes: 15,
      assetImage: 'assets/images/project-durian-pisang.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('POWERGRO',
                style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
                  letterSpacing: 1.5, color: AppTheme.primary)),
              const SizedBox(height: 4),
              Text('Baja No.1 Malaysia',
                style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.forest)),
              Text('Produk organik untuk hasil tanaman terbaik.',
                style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted)),
            ]),
          ),
          const SizedBox(height: 16),

          // Tab bar
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: _tabs.map((t) {
                final active = _tab == t.$1;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _tab = t.$1),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                      decoration: BoxDecoration(
                        color: active ? AppTheme.forest : AppTheme.secondary,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(t.$2,
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: active ? Colors.white : AppTheme.forest,
                        )),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),

          if (_tab == 'komuniti') _buildKomuniti(),
          if (_tab == 'ejen') const _EjenSection(),
          if (_tab == 'testimoni') _buildTestimoni(),
          if (_tab == 'faq') _buildFaq(),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  String _testimoniFilter = 'Semua';

  Widget _buildTestimoni() {
    const cropFilters = ['Semua', 'Durian', 'Padi', 'Sawit', 'Buah-buahan', 'Sayur-sayuran'];

    final shown = _testimoniFilter == 'Semua'
        ? kTestimonials
        : kTestimonials.where((t) => t['crop'] == _testimoniFilter).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Header banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [AppTheme.forest, AppTheme.primary],
              begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), shape: BoxShape.circle),
              child: const Icon(Icons.format_quote, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Apa Kata Mereka?',
                style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
              Text('Tanaman Semakin Subur Bersama PowerGRO',
                style: GoogleFonts.poppins(fontSize: 10, color: Colors.white.withOpacity(0.75))),
            ])),
          ]),
        ),
        const SizedBox(height: 14),

        // Crop filter chips
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: cropFilters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final f = cropFilters[i];
              final active = _testimoniFilter == f;
              return GestureDetector(
                onTap: () => setState(() => _testimoniFilter = f),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                  decoration: BoxDecoration(
                    color: active ? AppTheme.forest : Colors.white,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: active ? AppTheme.forest : AppTheme.border),
                    boxShadow: active ? [AppTheme.shadowCard] : [],
                  ),
                  child: Text(f,
                    style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700,
                      color: active ? Colors.white : AppTheme.forest)),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 14),

        if (shown.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text('Tiada testimoni untuk kategori ini.',
                style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted)),
            ),
          )
        else
          ...shown.map((t) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.border.withOpacity(0.6)),
                boxShadow: [AppTheme.shadowCard],
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: List.generate(5, (i) =>
                  Icon(Icons.star, size: 13,
                    color: i < (t['rating'] as int) ? AppTheme.amberCta : AppTheme.border))),
                const SizedBox(height: 10),
                Text('"${t['text']}"',
                  style: GoogleFonts.poppins(fontSize: 12, height: 1.6, color: Colors.black87,
                    fontStyle: FontStyle.italic)),
                const SizedBox(height: 10),
                Row(children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: AppTheme.primary.withOpacity(0.12),
                    child: Text((t['name'] as String)[0],
                      style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w800,
                        color: AppTheme.primary)),
                  ),
                  const SizedBox(width: 8),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t['name'] as String,
                      style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700,
                        color: AppTheme.forest)),
                    Text(t['role'] as String,
                      style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted)),
                  ]),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(t['crop'] as String,
                      style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
                        color: AppTheme.primary)),
                  ),
                ]),
              ]),
            ),
          )),
      ]),
    );
  }

  Widget _buildFaq() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Header
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.forest,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), shape: BoxShape.circle),
              child: const Icon(Icons.help_outline, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Ada Soalan Yang Ingin Ditanya?',
                style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
              Text('${kFaqs.length} soalan lazim tentang PowerGRO',
                style: GoogleFonts.poppins(fontSize: 10, color: Colors.white.withOpacity(0.7))),
            ])),
          ]),
        ),
        const SizedBox(height: 14),
        ...kFaqs.map((f) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _FaqItem(q: f['q']!, a: f['a']!),
        )),
      ]),
    );
  }

  String _communityFilter = 'Semua';

  Widget _buildKomuniti() {
    const productFilters = [
      'Semua', 'PG-Microb PowerGRO', 'Combo Attack', 'Baja AtoZ',
      'MistGRO Booster', 'Power Attack',
    ];

    final filtered = _communityFilter == 'Semua'
        ? _posts
        : _posts.where((p) => p.product.contains(_communityFilter)).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Banner
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppTheme.forest, AppTheme.primary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.18),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.groups_outlined, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Ulasan Produk PowerGRO',
                style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
              Text('Peladang kongsi gambar & pengalaman sebenar',
                style: GoogleFonts.poppins(fontSize: 10, color: Colors.white.withOpacity(0.75))),
            ])),
          ]),
        ),
        const SizedBox(height: 14),

        // Share button
        GestureDetector(
          onTap: () => _showPostForm(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.primary.withOpacity(0.3)),
              boxShadow: [AppTheme.shadowCard],
            ),
            child: Row(children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: AppTheme.primary.withOpacity(0.12),
                child: Icon(Icons.person_outline, size: 18, color: AppTheme.primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text('Kongsi pengalaman & foto produk anda...',
                  style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted)),
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.add_photo_alternate_outlined, color: AppTheme.primary, size: 18),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 14),

        // Product filter chips
        Text('TAPIS MENGIKUT PRODUK',
          style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
            letterSpacing: 1.2, color: AppTheme.muted)),
        const SizedBox(height: 8),
        SizedBox(
          height: 34,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: productFilters.map((f) {
              final active = _communityFilter == f;
              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: GestureDetector(
                  onTap: () => setState(() => _communityFilter = f),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: active ? AppTheme.forest : Colors.white,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: active ? AppTheme.forest : AppTheme.border),
                    ),
                    child: Text(f,
                      style: GoogleFonts.poppins(
                        fontSize: 10, fontWeight: FontWeight.w700,
                        color: active ? Colors.white : AppTheme.forest)),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 10),

        // Post count
        Text('${filtered.length} ulasan produk',
          style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w600, color: AppTheme.muted)),
        const SizedBox(height: 10),

        // Feed
        ...filtered.asMap().entries.map((e) {
          final realIndex = _posts.indexOf(e.value);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _CommunityCard(
              post: e.value,
              onLike: () => setState(() {
                if (realIndex >= 0) _posts[realIndex] = _posts[realIndex].copyWithLike();
              }),
            ),
          );
        }),

        const SizedBox(height: 8),
      ]),
    );
  }

  void _showPostForm(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _PostFormSheet(
        onSubmit: (post) {
          setState(() => _posts.insert(0, post));
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Catatan berjaya dikongsi!',
                style: GoogleFonts.poppins(fontSize: 12)),
              backgroundColor: AppTheme.primary,
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }

}

class _FaqItem extends StatefulWidget {
  final String q;
  final String a;
  const _FaqItem({required this.q, required this.a});

  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _open = !_open),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.border.withOpacity(0.6)),
          boxShadow: [AppTheme.shadowCard],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(widget.q,
              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.forest))),
            Icon(_open ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              size: 18, color: AppTheme.muted),
          ]),
          if (_open) ...[
            const SizedBox(height: 8),
            Text(widget.a,
              style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted, height: 1.5)),
          ],
        ]),
      ),
    );
  }
}

// ─── Community data model ───────────────────────────────────────────────────

class _CommunityPost {
  final String name;
  final String cropTag;
  final String product;
  final int rating;
  final String text;
  final String date;
  final int likes;
  final bool likedByMe;
  final String? imagePath;
  final String? assetImage;

  const _CommunityPost({
    required this.name,
    required this.cropTag,
    required this.rating,
    required this.text,
    required this.date,
    this.product = '',
    this.likes = 0,
    this.likedByMe = false,
    this.imagePath,
    this.assetImage,
  });

  _CommunityPost copyWithLike() => _CommunityPost(
    name: name, cropTag: cropTag, product: product, rating: rating, text: text,
    date: date, imagePath: imagePath, assetImage: assetImage,
    likes: likedByMe ? likes - 1 : likes + 1,
    likedByMe: !likedByMe,
  );
}

// ─── Community post card ─────────────────────────────────────────────────────

class _CommunityCard extends StatelessWidget {
  final _CommunityPost post;
  final VoidCallback onLike;
  const _CommunityCard({required this.post, required this.onLike});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border.withOpacity(0.6)),
        boxShadow: [AppTheme.shadowCard],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Header
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          child: Row(children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: AppTheme.primary.withOpacity(0.15),
              child: Text(
                post.name.isNotEmpty ? post.name[0].toUpperCase() : '?',
                style: GoogleFonts.poppins(
                  fontSize: 14, fontWeight: FontWeight.w800, color: AppTheme.primary),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(post.name,
                style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.forest)),
              const SizedBox(height: 3),
              Wrap(spacing: 4, runSpacing: 4, children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(post.cropTag,
                    style: GoogleFonts.poppins(fontSize: 8, fontWeight: FontWeight.w700, color: AppTheme.primary)),
                ),
                if (post.product.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.amberCta.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(post.product,
                      style: GoogleFonts.poppins(fontSize: 8, fontWeight: FontWeight.w700, color: AppTheme.forest)),
                  ),
                Text(post.date,
                  style: GoogleFonts.poppins(fontSize: 8, color: AppTheme.muted)),
              ]),
            ])),
            // Stars
            Row(children: List.generate(5, (i) =>
              Icon(Icons.star, size: 10,
                color: i < post.rating ? AppTheme.amberCta : AppTheme.border))),
          ]),
        ),

        // Image (from camera/gallery or bundled asset)
        if (post.imagePath != null)
          ClipRRect(
            borderRadius: BorderRadius.zero,
            child: Image.file(
              File(post.imagePath!),
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          )
        else if (post.assetImage != null)
          ClipRRect(
            borderRadius: BorderRadius.zero,
            child: Image.asset(
              post.assetImage!,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
          ),

        // Text
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
          child: Text(post.text,
            style: GoogleFonts.poppins(fontSize: 12, height: 1.5, color: Colors.black87)),
        ),

        // Footer: like
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
          child: Row(children: [
            GestureDetector(
              onTap: onLike,
              child: Row(children: [
                Icon(
                  post.likedByMe ? Icons.favorite : Icons.favorite_border,
                  size: 18,
                  color: post.likedByMe ? Colors.redAccent : AppTheme.muted,
                ),
                const SizedBox(width: 4),
                Text('${post.likes}',
                  style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.muted)),
              ]),
            ),
          ]),
        ),
      ]),
    );
  }
}

// ─── Post submission form ────────────────────────────────────────────────────

class _PostFormSheet extends StatefulWidget {
  final void Function(_CommunityPost) onSubmit;
  const _PostFormSheet({required this.onSubmit});

  @override
  State<_PostFormSheet> createState() => _PostFormSheetState();
}

class _PostFormSheetState extends State<_PostFormSheet> {
  final _nameCtrl = TextEditingController();
  final _textCtrl = TextEditingController();
  String _cropTag = 'Durian';
  String _productTag = 'PG-Microb PowerGRO';
  int _rating = 5;
  XFile? _image;
  bool _submitting = false;

  static const _crops = [
    'Durian', 'Padi', 'Sawit', 'Pisang', 'Sayur-sayuran',
    'Buah-buahan', 'Bunga', 'Lain-lain'
  ];

  static const _products = [
    'PG-Microb PowerGRO',
    'Combo Attack Organic Pesticide',
    'Power Attack Organic Pesticide',
    'Power Attack Organic Wetting Agent',
    'Baja AtoZ',
    'MistGRO Booster',
    'Combo MistGRO + Baja AtoZ',
  ];

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
        source: ImageSource.gallery, imageQuality: 75);
    if (file != null) setState(() => _image = file);
  }

  Future<void> _takePicture() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
        source: ImageSource.camera, imageQuality: 75);
    if (file != null) setState(() => _image = file);
  }

  void _submit() {
    if (_nameCtrl.text.trim().isEmpty || _textCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Sila isi nama dan ulasan anda.',
            style: GoogleFonts.poppins(fontSize: 12)),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    setState(() => _submitting = true);
    final now = DateTime.now();
    final date = '${now.day} ${_monthName(now.month)} ${now.year}';
    widget.onSubmit(_CommunityPost(
      name: _nameCtrl.text.trim(),
      cropTag: _cropTag,
      product: _productTag,
      rating: _rating,
      text: _textCtrl.text.trim(),
      date: date,
      imagePath: _image?.path,
    ));
  }

  String _monthName(int m) => const [
    '', 'Jan', 'Feb', 'Mac', 'Apr', 'Mei', 'Jun',
    'Jul', 'Ogs', 'Sep', 'Okt', 'Nov', 'Dis'
  ][m];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Handle
          Center(
            child: Container(
              width: 48, height: 5,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppTheme.border, borderRadius: BorderRadius.circular(100)),
            ),
          ),
          Text('Kongsi Pengalaman Produk',
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.forest)),
          Text('Kongsi gambar & ulasan produk PowerGRO yang anda guna',
            style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.muted)),
          const SizedBox(height: 18),

          // Name
          Text('NAMA ANDA', style: _labelStyle()),
          const SizedBox(height: 6),
          _inputField(_nameCtrl, 'cth: Encik Ahmad'),
          const SizedBox(height: 14),

          // Product selector
          Text('PRODUK POWERGRO', style: _labelStyle()),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.border),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _productTag,
                isExpanded: true,
                style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.forest),
                onChanged: (v) => setState(() => _productTag = v!),
                items: _products.map((p) => DropdownMenuItem(
                  value: p,
                  child: Text(p, style: GoogleFonts.poppins(fontSize: 12)),
                )).toList(),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Crop type
          Text('JENIS TANAMAN', style: _labelStyle()),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6, runSpacing: 6,
            children: _crops.map((c) {
              final sel = _cropTag == c;
              return GestureDetector(
                onTap: () => setState(() => _cropTag = c),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: sel ? AppTheme.forest : AppTheme.secondary,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(c,
                    style: GoogleFonts.poppins(
                      fontSize: 11, fontWeight: FontWeight.w700,
                      color: sel ? Colors.white : AppTheme.forest)),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),

          // Rating
          Text('PENILAIAN', style: _labelStyle()),
          const SizedBox(height: 8),
          Row(children: List.generate(5, (i) => GestureDetector(
            onTap: () => setState(() => _rating = i + 1),
            child: Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Icon(Icons.star, size: 30,
                color: i < _rating ? AppTheme.amberCta : AppTheme.border),
            ),
          ))),
          const SizedBox(height: 14),

          // Feedback text
          Text('ULASAN', style: _labelStyle()),
          const SizedBox(height: 6),
          TextField(
            controller: _textCtrl,
            maxLines: 4,
            style: GoogleFonts.poppins(fontSize: 13),
            decoration: InputDecoration(
              hintText: 'Ceritakan pengalaman anda menggunakan PowerGRO...',
              hintStyle: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted),
              filled: true,
              fillColor: AppTheme.background,
              contentPadding: const EdgeInsets.all(14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppTheme.border)),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppTheme.border)),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppTheme.primary, width: 2)),
            ),
          ),
          const SizedBox(height: 14),

          // Photo upload
          Text('FOTO (PILIHAN)', style: _labelStyle()),
          const SizedBox(height: 8),
          if (_image != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(File(_image!.path),
                height: 140, width: double.infinity, fit: BoxFit.cover),
            ),
            const SizedBox(height: 8),
          ],
          Row(children: [
            Expanded(
              child: _iconButton(
                icon: Icons.photo_library_outlined,
                label: 'Galeri',
                onTap: _pickImage,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _iconButton(
                icon: Icons.camera_alt_outlined,
                label: 'Kamera',
                onTap: _takePicture,
              ),
            ),
          ]),
          const SizedBox(height: 20),

          // Submit
          GestureDetector(
            onTap: _submitting ? null : _submit,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: _submitting ? AppTheme.muted : AppTheme.primary,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.send_rounded, color: Colors.white, size: 16),
                const SizedBox(width: 8),
                Text('Kongsi Sekarang',
                  style: GoogleFonts.poppins(
                    fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
              ]),
            ),
          ),
        ]),
      ),
    );
  }

  TextStyle _labelStyle() => GoogleFonts.poppins(
    fontSize: 9, fontWeight: FontWeight.w700,
    letterSpacing: 1.2, color: AppTheme.muted);

  Widget _inputField(TextEditingController ctrl, String hint) => TextField(
    controller: ctrl,
    style: GoogleFonts.poppins(fontSize: 13),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted),
      filled: true, fillColor: AppTheme.background,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.border)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.border)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.primary, width: 2)),
    ),
  );

  Widget _iconButton({required IconData icon, required String label, required VoidCallback onTap}) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: AppTheme.secondary,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.border),
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, size: 16, color: AppTheme.forest),
            const SizedBox(width: 6),
            Text(label,
              style: GoogleFonts.poppins(
                fontSize: 11, fontWeight: FontWeight.w600, color: AppTheme.forest)),
          ]),
        ),
      );
}

// ─── Ejen tab inside PowerGRO ────────────────────────────────────────────────

class _EjenSection extends StatefulWidget {
  const _EjenSection();

  @override
  State<_EjenSection> createState() => _EjenSectionState();
}

class _EjenSectionState extends State<_EjenSection> {
  String _selectedState = 'Semua';
  String _search = '';

  final _stateNames = ['Semua', ...kAgents.map((g) => g['state'] as String)];

  List<Map<String, dynamic>> get _displayed {
    List<Map<String, dynamic>> groups = _selectedState == 'Semua'
        ? List.from(kAgents)
        : kAgents.where((g) => g['state'] == _selectedState).toList();

    if (_search.trim().isNotEmpty) {
      final q = _search.trim().toLowerCase();
      groups = groups.map((g) {
        final agents = (g['agents'] as List)
            .where((a) =>
                (a['name'] as String).toLowerCase().contains(q) ||
                (a['area'] as String? ?? '').toLowerCase().contains(q))
            .toList();
        return {...g, 'agents': agents};
      }).where((g) => (g['agents'] as List).isNotEmpty).toList();
    }

    return groups;
  }

  int get _total => _displayed.fold(0, (s, g) => s + (g['agents'] as List).length);

  Future<void> _openWa(String number) async =>
      launchUrl(Uri.parse('https://wa.me/$number'), mode: LaunchMode.externalApplication);

  Future<void> _openEmail(String email) async =>
      launchUrl(Uri(scheme: 'mailto', path: email));

  @override
  Widget build(BuildContext context) {
    final groups = _displayed;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Header card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.forest,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.people_outline, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Ejen PowerGRO',
                style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
              Text('$_total ejen aktif di seluruh Malaysia',
                style: GoogleFonts.poppins(fontSize: 10, color: Colors.white.withOpacity(0.7))),
            ])),
          ]),
        ),
        const SizedBox(height: 14),

        // Search bar
        Container(
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.border),
            boxShadow: [AppTheme.shadowCard],
          ),
          child: TextField(
            onChanged: (v) => setState(() => _search = v),
            style: GoogleFonts.poppins(fontSize: 12),
            decoration: InputDecoration(
              hintText: 'Cari nama ejen atau kawasan...',
              hintStyle: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted),
              prefixIcon: Icon(Icons.search, size: 18, color: AppTheme.muted),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 11),
            ),
          ),
        ),
        const SizedBox(height: 10),

        // State dropdown (compact — fits better in tab context)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTheme.border),
            boxShadow: [AppTheme.shadowCard],
          ),
          child: Row(children: [
            Icon(Icons.location_on_outlined, size: 16, color: AppTheme.primary),
            const SizedBox(width: 8),
            Text('Negeri: ',
              style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.forest)),
            Expanded(
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedState,
                  isExpanded: true,
                  style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.forest),
                  icon: Icon(Icons.keyboard_arrow_down, size: 18, color: AppTheme.muted),
                  onChanged: (v) => setState(() => _selectedState = v!),
                  items: _stateNames.map((s) => DropdownMenuItem(
                    value: s,
                    child: Text(s, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.forest)),
                  )).toList(),
                ),
              ),
            ),
          ]),
        ),
        const SizedBox(height: 14),

        // Agent groups
        ...groups.map((g) => _AgentGroup(
          group: g,
          onWhatsApp: _openWa,
          onEmail: _openEmail,
        )),

        if (groups.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(children: [
                Icon(Icons.search_off, size: 40, color: AppTheme.muted),
                const SizedBox(height: 8),
                Text('Tiada ejen ditemui',
                  style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.muted)),
              ]),
            ),
          ),

        const SizedBox(height: 8),
      ]),
    );
  }
}

class _AgentGroup extends StatefulWidget {
  final Map<String, dynamic> group;
  final Future<void> Function(String) onWhatsApp;
  final Future<void> Function(String) onEmail;
  const _AgentGroup({required this.group, required this.onWhatsApp, required this.onEmail});

  @override
  State<_AgentGroup> createState() => _AgentGroupState();
}

class _AgentGroupState extends State<_AgentGroup> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final agents = widget.group['agents'] as List;
    final state = widget.group['state'] as String;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border.withOpacity(0.6)),
        boxShadow: [AppTheme.shadowCard],
      ),
      child: Column(children: [
        // State header row (tappable)
        GestureDetector(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: Row(children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.location_on_outlined, size: 16, color: AppTheme.primary),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(state,
                  style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700,
                    color: AppTheme.forest)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text('${agents.length} ejen',
                  style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
                    color: AppTheme.primary)),
              ),
              const SizedBox(width: 8),
              Icon(_expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                size: 18, color: AppTheme.muted),
            ]),
          ),
        ),

        // Agent list
        if (_expanded)
          ...agents.map((a) {
            final agent = a as Map<String, dynamic>;
            return Container(
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(agent['name'] as String,
                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700,
                    color: AppTheme.forest)),
                if (agent['area'] != null) ...[
                  const SizedBox(height: 2),
                  Row(children: [
                    Icon(Icons.place_outlined, size: 11, color: AppTheme.muted),
                    const SizedBox(width: 3),
                    Text(agent['area'] as String,
                      style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted)),
                  ]),
                ],
                if (agent['address'] != null) ...[
                  const SizedBox(height: 2),
                  Text(agent['address'] as String,
                    style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted, height: 1.4),
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
                const SizedBox(height: 8),
                Row(children: [
                  if (agent['whatsapp'] != null)
                    Expanded(
                      child: GestureDetector(
                        onTap: () => widget.onWhatsApp(agent['whatsapp'] as String),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          decoration: BoxDecoration(
                            color: AppTheme.whatsapp,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            const FaIcon(FontAwesomeIcons.whatsapp, size: 13, color: Colors.white),
                            const SizedBox(width: 5),
                            Text('WhatsApp',
                              style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700,
                                color: Colors.white)),
                          ]),
                        ),
                      ),
                    ),
                  if (agent['whatsapp'] != null && agent['email'] != null)
                    const SizedBox(width: 8),
                  if (agent['email'] != null)
                    GestureDetector(
                      onTap: () => widget.onEmail(agent['email'] as String),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                        decoration: BoxDecoration(
                          color: AppTheme.secondary,
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: AppTheme.border),
                        ),
                        child: const Icon(Icons.email_outlined, size: 16, color: Colors.black87),
                      ),
                    ),
                ]),
              ]),
            );
          }),
      ]),
    );
  }
}
