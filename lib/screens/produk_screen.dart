import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:teknoganik_hijau_app/core/theme.dart';
import 'package:teknoganik_hijau_app/core/constants.dart';

class ProdukScreen extends StatefulWidget {
  const ProdukScreen({super.key});

  @override
  State<ProdukScreen> createState() => _ProdukScreenState();
}

class _ProdukScreenState extends State<ProdukScreen> {
  String _filter = 'Semua';
  // 0 = default, 1 = low→high, 2 = high→low
  int _sortMode = 0;

  static const _categories = ['Semua', 'Baja', 'Racun', 'Pakej'];

  Future<void> _launchWa([String? product]) async {
    final msg = product != null
        ? Uri.encodeComponent(
            'Salam, saya berminat untuk membeli produk PowerGRO: $product. Boleh dapatkan maklumat lanjut?')
        : Uri.encodeComponent(
            'Salam, saya berminat untuk membeli produk PowerGRO. Boleh bantu?');
    await launchUrl(
      Uri.parse('https://wa.me/601111992347?text=$msg'),
      mode: LaunchMode.externalApplication,
    );
  }

  int _parsePrice(String price) {
    final m = RegExp(r'RM(\d+)').firstMatch(price);
    return m != null ? int.parse(m.group(1)!) : 0;
  }

  List<Map<String, dynamic>> get _filtered {
    List<Map<String, dynamic>> list;
    if (_filter == 'Semua') {
      list = List.from(kProducts);
    } else if (_filter == 'Baja') {
      list = kProducts
          .where((p) =>
              (p['name'] as String).toLowerCase().contains('baja') ||
              (p['name'] as String).toLowerCase().contains('mistgro') ||
              (p['name'] as String).toLowerCase().contains('microb'))
          .toList();
    } else if (_filter == 'Racun') {
      list = kProducts
          .where((p) =>
              (p['name'] as String).toLowerCase().contains('pesticide') ||
              (p['name'] as String).toLowerCase().contains('attack'))
          .toList();
    } else if (_filter == 'Pakej') {
      list = kProducts
          .where((p) => (p['name'] as String).toLowerCase().contains('combo'))
          .toList();
    } else {
      list = List.from(kProducts);
    }

    if (_sortMode == 1) {
      list.sort((a, b) => _parsePrice(a['price'] as String).compareTo(_parsePrice(b['price'] as String)));
    } else if (_sortMode == 2) {
      list.sort((a, b) => _parsePrice(b['price'] as String).compareTo(_parsePrice(a['price'] as String)));
    }
    return list;
  }

  void _cycleSort() => setState(() => _sortMode = (_sortMode + 1) % 3);

  String get _sortLabel {
    switch (_sortMode) {
      case 1: return 'Rendah–Tinggi';
      case 2: return 'Tinggi–Rendah';
      default: return 'Susun Harga';
    }
  }

  void _showProductDetail(BuildContext context, Map<String, dynamic> product) {
    final detail = kProductDetails.firstWhere(
      (d) => d['id'] == product['id'],
      orElse: () => <String, dynamic>{},
    );
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ProductDetailSheet(product: product, detail: detail),
    );
  }

  Future<void> _showCategorySheet(BuildContext context) async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      useSafeArea: true,
      builder: (ctx) {
        final bottomPad = MediaQuery.of(ctx).padding.bottom;
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: EdgeInsets.fromLTRB(20, 8, 20, bottomPad + 20),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 44, height: 5,
              margin: const EdgeInsets.only(bottom: 18),
              decoration: BoxDecoration(color: AppTheme.border, borderRadius: BorderRadius.circular(100)),
            ),
            Text('Pilih Kategori',
              style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.forest)),
            const SizedBox(height: 18),
            ..._categories.map((c) {
              final active = _filter == c;
              return GestureDetector(
                onTap: () => Navigator.pop(ctx, c),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  decoration: BoxDecoration(
                    color: active ? AppTheme.forest : AppTheme.secondary,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: active ? AppTheme.forest : AppTheme.border),
                  ),
                  child: Row(children: [
                    Text(c,
                      style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w700,
                        color: active ? Colors.white : AppTheme.forest)),
                    const Spacer(),
                    if (active) const Icon(Icons.check, size: 18, color: Colors.white),
                  ]),
                ),
              );
            }),
          ]),
        );
      },
    );
    if (selected != null && selected != _filter) {
      setState(() => _filter = selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = _filtered;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header banner
          Container(
            margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.forest, AppTheme.primary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('POWERGRO',
                    style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
                      letterSpacing: 1.5, color: Colors.white.withOpacity(0.7))),
                  const SizedBox(height: 4),
                  Text('Beli Produk\nSekarang',
                    style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w800,
                      color: Colors.white, height: 1.2)),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () => _launchWa(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppTheme.amberCta,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Flexible(
                          child: Text('Hubungi Kami',
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700,
                              color: AppTheme.amberCtaFg)),
                        ),
                        const SizedBox(width: 4),
                        Icon(Icons.chevron_right, size: 14, color: AppTheme.amberCtaFg),
                      ]),
                    ),
                  ),
                ]),
              ),
              const SizedBox(width: 10),
              Image.asset('assets/images/produk-horizontal.png',
                width: 130, height: 120, fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Image.asset(
                  'assets/images/product-bottle.jpg',
                  width: 110, height: 120, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___2) => const SizedBox(width: 110))),
            ]),
          ),
          const SizedBox(height: 16),

          // Section title + count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Produk Kami',
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w800,
                    color: AppTheme.forest)),
                Text('${products.length} produk',
                  style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.muted)),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Filter bar: Kategori | Sort
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.border),
                boxShadow: [AppTheme.shadowCard],
              ),
              child: IntrinsicHeight(
                child: Row(children: [
                  // Kategori side
                  Expanded(
                    child: GestureDetector(
                      onTap: () => _showCategorySheet(context),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Icon(Icons.filter_list, size: 15,
                            color: _filter != 'Semua' ? AppTheme.primary : AppTheme.forest),
                          const SizedBox(width: 6),
                          Text(
                            _filter == 'Semua' ? 'Kategori' : _filter,
                            style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700,
                              color: _filter != 'Semua' ? AppTheme.primary : AppTheme.forest),
                          ),
                          if (_filter != 'Semua') ...[
                            const SizedBox(width: 4),
                            Container(
                              width: 7, height: 7,
                              decoration: BoxDecoration(
                                color: AppTheme.primary, shape: BoxShape.circle),
                            ),
                          ],
                        ]),
                      ),
                    ),
                  ),
                  // Divider
                  VerticalDivider(width: 1, color: AppTheme.border),
                  // Sort side
                  Expanded(
                    child: GestureDetector(
                      onTap: _cycleSort,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Icon(Icons.swap_vert, size: 15,
                            color: _sortMode > 0 ? AppTheme.primary : AppTheme.forest),
                          const SizedBox(width: 6),
                          Text(_sortLabel,
                            style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700,
                              color: _sortMode > 0 ? AppTheme.primary : AppTheme.forest)),
                        ]),
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Product grid (2 columns)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.68,
              ),
              itemCount: products.length,
              itemBuilder: (_, i) {
                final p = products[i];
                return _ProductGridCard(
                  product: p,
                  onTap: () => _showProductDetail(context, p),
                );
              },
            ),
          ),

          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _ProductGridCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final VoidCallback onTap;
  const _ProductGridCard({required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final hasVariants = product['variants'] as bool;
    final img = product['img'] as String? ?? 'assets/images/product-bottle.jpg';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.border.withOpacity(0.6)),
          boxShadow: [AppTheme.shadowCard],
        ),
        child: Column(children: [
          // Image
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Stack(fit: StackFit.expand, children: [
                Image.asset(img, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppTheme.secondary,
                    child: Icon(Icons.shopping_bag, size: 40, color: AppTheme.primary))),
                if (hasVariants)
                  Positioned(
                    top: 8, left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppTheme.forest.withOpacity(0.88),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text('Pelbagai Saiz',
                        style: GoogleFonts.poppins(fontSize: 8, fontWeight: FontWeight.w700,
                          color: Colors.white)),
                    ),
                  ),
              ]),
            ),
          ),
          // Info
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(product['name'] as String,
                style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700,
                  color: AppTheme.forest, height: 1.3),
                maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 3),
              Text(product['price'] as String,
                style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w800,
                  color: AppTheme.primary)),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 7),
                decoration: BoxDecoration(
                  color: AppTheme.amberCta,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Icon(Icons.shopping_cart_outlined, size: 12, color: Colors.white),
                  const SizedBox(width: 4),
                  Text(hasVariants ? 'Pilih & Beli' : 'Beli Sekarang',
                    style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700,
                      color: Colors.white)),
                ]),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ─── Product detail bottom sheet ─────────────────────────────────────────────

class _ProductDetailSheet extends StatefulWidget {
  final Map<String, dynamic> product;
  final Map<String, dynamic> detail;
  const _ProductDetailSheet({required this.product, required this.detail});

  @override
  State<_ProductDetailSheet> createState() => _ProductDetailSheetState();
}

class _ProductDetailSheetState extends State<_ProductDetailSheet> {
  int _sizeIdx = 0;
  int _qty = 1;

  List<Map<String, dynamic>> get _sizes =>
      (widget.detail['sizes'] as List?)?.cast<Map<String, dynamic>>() ?? [];

  int get _unitPrice => _sizes.isNotEmpty ? (_sizes[_sizeIdx]['price'] as int) : 0;
  int get _total => _unitPrice * _qty;

  Future<void> _order() async {
    final name = widget.product['name'] as String;
    final size = _sizes.isNotEmpty ? _sizes[_sizeIdx]['label'] as String : '';
    final msg = Uri.encodeComponent(
      'Salam, saya ingin membuat pesanan PowerGRO:\n\n'
      '📦 Produk: $name\n'
      '📐 Saiz: $size\n'
      '🔢 Kuantiti: $_qty unit\n'
      '💰 Jumlah: RM${_total.toStringAsFixed(2)}\n\n'
      'Boleh saya dapatkan maklumat lanjut?'
    );
    await launchUrl(
      Uri.parse('https://wa.me/601111992347?text=$msg'),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    final name = widget.product['name'] as String;
    final img = widget.product['img'] as String? ?? 'assets/images/product-bottle.jpg';
    final desc = widget.detail['desc'] as String? ?? '';
    final usage = widget.detail['usage'] as String? ?? '';
    final hasSizes = _sizes.isNotEmpty;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 16),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          // Handle
          Center(
            child: Container(
              width: 44, height: 5,
              margin: const EdgeInsets.only(top: 10, bottom: 0),
              decoration: BoxDecoration(
                color: AppTheme.border, borderRadius: BorderRadius.circular(100)),
            ),
          ),
          // Product image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            child: Image.asset(img,
              height: 220, width: double.infinity, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 220, color: AppTheme.secondary,
                child: Icon(Icons.shopping_bag, size: 60, color: AppTheme.primary))),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Name
              Text(name,
                style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w800,
                  color: AppTheme.forest)),
              const SizedBox(height: 4),

              // Description
              if (desc.isNotEmpty) ...[
                Text(desc,
                  style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted, height: 1.6)),
                const SizedBox(height: 8),
              ],

              // Usage
              if (usage.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Icon(Icons.info_outline, size: 14, color: AppTheme.primary),
                    const SizedBox(width: 6),
                    Expanded(child: Text('Cara guna: $usage',
                      style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.forest, height: 1.5))),
                  ]),
                ),
              const SizedBox(height: 16),

              // Size selector
              if (hasSizes) ...[
                Text('PILIH SAIZ',
                  style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
                    letterSpacing: 1.2, color: AppTheme.muted)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8, runSpacing: 8,
                  children: _sizes.asMap().entries.map((e) {
                    final active = _sizeIdx == e.key;
                    final sz = e.value;
                    return GestureDetector(
                      onTap: () => setState(() { _sizeIdx = e.key; _qty = 1; }),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                        decoration: BoxDecoration(
                          color: active ? AppTheme.forest : Colors.white,
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            color: active ? AppTheme.forest : AppTheme.border),
                          boxShadow: active ? [AppTheme.shadowCard] : [],
                        ),
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          Text(sz['label'] as String,
                            style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700,
                              color: active ? Colors.white : AppTheme.forest)),
                          Text('RM${sz['price']}',
                            style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w600,
                              color: active ? Colors.white.withOpacity(0.85) : AppTheme.primary)),
                        ]),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
              ],

              // Quantity + total
              Row(children: [
                Text('Kuantiti',
                  style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700,
                    color: AppTheme.forest)),
                const Spacer(),
                // Minus
                GestureDetector(
                  onTap: () => setState(() => _qty = (_qty - 1).clamp(1, 99)),
                  child: Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.border),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Icon(Icons.remove, size: 16, color: AppTheme.forest),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('$_qty',
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w800,
                      color: AppTheme.forest)),
                ),
                // Plus
                GestureDetector(
                  onTap: () => setState(() => _qty++),
                  child: Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(
                      color: AppTheme.primary,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: const Icon(Icons.add, size: 16, color: Colors.white),
                  ),
                ),
              ]),
              const SizedBox(height: 16),

              // Total price block
              if (hasSizes && _total > 0) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppTheme.secondary,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Jumlah Harga',
                      style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600,
                        color: AppTheme.muted)),
                    const SizedBox(height: 2),
                    Row(crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text('RM${_total.toStringAsFixed(2)}',
                          style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w800,
                            color: AppTheme.primary)),
                        if (_qty > 1) ...[
                          const SizedBox(width: 6),
                          Text('(RM$_unitPrice × $_qty unit)',
                            style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.muted)),
                        ],
                      ],
                    ),
                  ]),
                ),
                const SizedBox(height: 16),
              ],

              // Order button
              GestureDetector(
                onTap: _order,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    color: AppTheme.amberCta,
                    borderRadius: BorderRadius.circular(100),
                    boxShadow: [AppTheme.shadowCard],
                  ),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 18),
                    const SizedBox(width: 8),
                    Text('Buat Pesanan via WhatsApp',
                      style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700,
                        color: Colors.white)),
                  ]),
                ),
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
            ]),
          ),
        ]),
      ),
    );
  }
}
