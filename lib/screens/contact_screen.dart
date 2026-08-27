import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:teknoganik_hijau_app/core/theme.dart';
import 'package:teknoganik_hijau_app/core/constants.dart';
import 'about_screen.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  Future<void> _launch(String url) async =>
      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  void _sendForm() {
    final name = _nameCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final msg = _msgCtrl.text.trim();

    if (name.isEmpty && msg.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Sila isi nama dan mesej anda.',
          style: GoogleFonts.poppins(fontSize: 12)),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
      ));
      return;
    }

    final waMsg = Uri.encodeComponent(
      'Salam, saya ingin menghubungi Teknoganik Hijau.\n\n'
      '👤 Nama: ${name.isEmpty ? "-" : name}\n'
      '📞 No. Telefon: ${phone.isEmpty ? "-" : phone}\n'
      '💬 Mesej: ${msg.isEmpty ? "-" : msg}',
    );
    _launch('https://wa.me/601111992347?text=$waMsg');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text('HUBUNGI',
            style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700,
              letterSpacing: 1.5, color: AppTheme.primary)),
          const SizedBox(height: 4),
          Text('Kami Sedia Membantu',
            style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w800, color: AppTheme.forest)),
          const SizedBox(height: 4),
          Text('Pilih saluran paling mudah untuk anda.',
            style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted)),
          const SizedBox(height: 20),

          // Quick action buttons
          Row(children: [
            Expanded(child: _QuickAction(
              icon: Icons.phone_outlined,
              label: 'Panggil',
              color: AppTheme.primary,
              bgColor: AppTheme.primary.withOpacity(0.1),
              onTap: () => _launch('tel:+601111992347'),
            )),
            const SizedBox(width: 10),
            Expanded(child: _QuickAction(
              icon: FontAwesomeIcons.whatsapp,
              label: 'WhatsApp',
              color: AppTheme.whatsapp,
              bgColor: AppTheme.whatsapp.withOpacity(0.12),
              onTap: () => _launch(kWaUrl),
              isFa: true,
            )),
            const SizedBox(width: 10),
            Expanded(child: _QuickAction(
              icon: Icons.mail_outline,
              label: 'Email',
              color: AppTheme.amberCtaFg,
              bgColor: AppTheme.amberCta.withOpacity(0.2),
              onTap: () => _launch('mailto:admin@teknoganikhijau.com'),
            )),
          ]),
          const SizedBox(height: 16),

          // Navigation links
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.border.withOpacity(0.6)),
              boxShadow: [AppTheme.shadowCard],
            ),
            child: Column(children: [
              _NavLink(
                icon: Icons.info_outline,
                label: 'Tentang Kami',
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const _InfoPage(
                    title: 'Tentang Kami',
                    child: AboutScreen()))),
              ),
              Divider(height: 1, color: AppTheme.border.withOpacity(0.6)),
              _NavLink(
                icon: Icons.people_outline,
                label: 'Ejen Kami',
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const _EjenPage())),
              ),
              Divider(height: 1, color: AppTheme.border.withOpacity(0.6)),
              _NavLink(
                icon: Icons.format_quote_outlined,
                label: 'Testimoni',
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const _TestimoniPage())),
              ),
              Divider(height: 1, color: AppTheme.border.withOpacity(0.6)),
              _NavLink(
                icon: Icons.help_outline,
                label: 'FAQ',
                onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const _FaqPage())),
              ),
            ]),
          ),
          const SizedBox(height: 20),

          // Offices
          Text('Pejabat Kami',
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.forest)),
          const SizedBox(height: 12),
          ...kOffices.map((o) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _OfficeCard(office: o),
          )),
          const SizedBox(height: 10),

          // Contact form
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppTheme.border),
              boxShadow: [AppTheme.shadowCard],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Hantar Mesej',
                style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.forest)),
              Text('Mesej anda akan dihantar melalui WhatsApp.',
                style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.muted)),
              const SizedBox(height: 14),
              _formField(_nameCtrl, 'Nama'),
              const SizedBox(height: 10),
              _formField(_phoneCtrl, 'Nombor Telefon', inputType: TextInputType.phone),
              const SizedBox(height: 10),
              _formField(_msgCtrl, 'Mesej', maxLines: 4),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: _sendForm,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Icon(Icons.send_rounded, color: Colors.white, size: 16),
                    const SizedBox(width: 8),
                    Text('Hantar via WhatsApp',
                      style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                  ]),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 16),

          // Social + footer
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.forest,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [AppTheme.shadowSoft],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Ikuti Kami',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 13, color: Colors.white)),
              const SizedBox(height: 12),
              Row(children: [
                _SocialBtn(icon: FontAwesomeIcons.facebook,
                  onTap: () => _launch('https://www.facebook.com/teknoganikhijau')),
                const SizedBox(width: 8),
                _SocialBtn(icon: FontAwesomeIcons.youtube,
                  onTap: () => _launch('https://www.youtube.com/@teknoganikhijau')),
                const SizedBox(width: 8),
                _SocialBtn(icon: FontAwesomeIcons.tiktok,
                  onTap: () => _launch('https://www.tiktok.com/@teknoganikhijau')),
                const SizedBox(width: 8),
                _SocialBtn(icon: FontAwesomeIcons.whatsapp,
                  onTap: () => _launch(kWaUrl)),
                const SizedBox(width: 8),
                _ShopeeSocialBtn(
                  onTap: () => _launch('https://shopee.com.my/teknoganikhijau')),
              ]),
              const SizedBox(height: 14),
              Text('© 2025 Teknoganik Hijau Sdn. Bhd. | 202001012935 (1369255-P)',
                style: GoogleFonts.poppins(fontSize: 9, color: Colors.white.withOpacity(0.5))),
              const SizedBox(height: 8),
              Wrap(spacing: 12, runSpacing: 6, children: [
                GestureDetector(
                  onTap: () => _launch('https://teknoganikhijau.com/privacy-policy/'),
                  child: Text('Privacy Policy',
                    style: GoogleFonts.poppins(fontSize: 10, color: Colors.white.withOpacity(0.65)))),
                GestureDetector(
                  onTap: () => _launch('https://teknoganikhijau.com/refund_returns/'),
                  child: Text('Refund Policy',
                    style: GoogleFonts.poppins(fontSize: 10, color: Colors.white.withOpacity(0.65)))),
                GestureDetector(
                  onTap: () => _launch('https://teknoganikhijau.com/shop/'),
                  child: Text('Shop',
                    style: GoogleFonts.poppins(fontSize: 10, color: Colors.white.withOpacity(0.65)))),
                GestureDetector(
                  onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const _EjenPage())),
                  child: Text('Ejen Kami',
                    style: GoogleFonts.poppins(fontSize: 10, color: Colors.white.withOpacity(0.65)))),
              ]),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _formField(TextEditingController ctrl, String hint,
      {int maxLines = 1, TextInputType? inputType}) {
    return TextField(
      controller: ctrl,
      maxLines: maxLines,
      keyboardType: inputType,
      style: GoogleFonts.poppins(fontSize: 13),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.poppins(color: AppTheme.muted, fontSize: 13),
        filled: true,
        fillColor: AppTheme.background,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.border)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: AppTheme.primary, width: 2)),
      ),
    );
  }
}

// ─── Info page wrapper ────────────────────────────────────────────────────────

class _InfoPage extends StatelessWidget {
  final String title;
  final Widget child;
  const _InfoPage({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.forest,
        foregroundColor: Colors.white,
        title: Text(title,
          style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
        elevation: 0,
      ),
      body: child,
    );
  }
}

// ─── Standalone Ejen page ─────────────────────────────────────────────────────

class _EjenPage extends StatefulWidget {
  const _EjenPage();

  @override
  State<_EjenPage> createState() => _EjenPageState();
}

class _EjenPageState extends State<_EjenPage> {
  String _state = 'Semua';
  String _search = '';

  List<Map<String, dynamic>> get _displayed {
    var groups = _state == 'Semua'
        ? List<Map<String, dynamic>>.from(kAgents)
        : kAgents.where((g) => g['state'] == _state).toList();

    if (_search.trim().isNotEmpty) {
      final q = _search.trim().toLowerCase();
      groups = groups.map((g) {
        final agents = (g['agents'] as List).where((a) =>
          (a['name'] as String).toLowerCase().contains(q) ||
          (a['area'] as String? ?? '').toLowerCase().contains(q)).toList();
        return {...g, 'agents': agents};
      }).where((g) => (g['agents'] as List).isNotEmpty).toList();
    }
    return groups;
  }

  int get _total => _displayed.fold(0, (s, g) => s + (g['agents'] as List).length);

  Future<void> _wa(String num) =>
      launchUrl(Uri.parse('https://wa.me/$num'), mode: LaunchMode.externalApplication);

  Future<void> _email(String e) =>
      launchUrl(Uri(scheme: 'mailto', path: e));

  @override
  Widget build(BuildContext context) {
    final groups = _displayed;
    final states = ['Semua', ...kAgents.map((g) => g['state'] as String)];

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.forest,
        foregroundColor: Colors.white,
        title: Text('Ejen Kami',
          style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Stats banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.forest,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(children: [
              Container(width: 44, height: 44,
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), shape: BoxShape.circle),
                child: const Icon(Icons.people_outline, color: Colors.white, size: 22)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Ejen PowerGRO Seluruh Malaysia',
                  style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w800, color: Colors.white)),
                Text('$_total ejen aktif ditemui',
                  style: GoogleFonts.poppins(fontSize: 10, color: Colors.white.withOpacity(0.7))),
              ])),
            ]),
          ),
          const SizedBox(height: 14),

          // Search
          Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.border),
              boxShadow: [AppTheme.shadowCard],
            ),
            child: TextField(
              onChanged: (v) => setState(() => _search = v),
              style: GoogleFonts.poppins(fontSize: 13),
              decoration: InputDecoration(
                hintText: 'Cari nama ejen atau kawasan...',
                hintStyle: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted),
                prefixIcon: Icon(Icons.search, size: 18, color: AppTheme.muted),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          const SizedBox(height: 10),

          // State dropdown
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
                    value: _state,
                    isExpanded: true,
                    style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.forest),
                    icon: Icon(Icons.keyboard_arrow_down, size: 18, color: AppTheme.muted),
                    onChanged: (v) => setState(() => _state = v!),
                    items: states.map((s) => DropdownMenuItem(
                      value: s,
                      child: Text(s, style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.forest)),
                    )).toList(),
                  ),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 14),

          ...groups.map((g) => _AgentGroupCard(group: g, onWa: _wa, onEmail: _email)),

          if (groups.isEmpty)
            Center(child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(children: [
                Icon(Icons.search_off, size: 40, color: AppTheme.muted),
                const SizedBox(height: 8),
                Text('Tiada ejen ditemui',
                  style: GoogleFonts.poppins(fontSize: 13, color: AppTheme.muted)),
              ]),
            )),
        ]),
      ),
    );
  }
}

class _AgentGroupCard extends StatefulWidget {
  final Map<String, dynamic> group;
  final Future<void> Function(String) onWa;
  final Future<void> Function(String) onEmail;
  const _AgentGroupCard({required this.group, required this.onWa, required this.onEmail});

  @override
  State<_AgentGroupCard> createState() => _AgentGroupCardState();
}

class _AgentGroupCardState extends State<_AgentGroupCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final agents = widget.group['agents'] as List;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border.withOpacity(0.6)),
        boxShadow: [AppTheme.shadowCard],
      ),
      child: Column(children: [
        GestureDetector(
          onTap: () => setState(() => _open = !_open),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: Row(children: [
              Container(width: 32, height: 32,
                decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                child: Icon(Icons.location_on_outlined, size: 16, color: AppTheme.primary)),
              const SizedBox(width: 10),
              Expanded(child: Text(widget.group['state'] as String,
                style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.forest))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(100)),
                child: Text('${agents.length} ejen',
                  style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700, color: AppTheme.primary))),
              const SizedBox(width: 8),
              Icon(_open ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, size: 18, color: AppTheme.muted),
            ]),
          ),
        ),
        if (_open) ...agents.map((a) {
          final agent = a as Map<String, dynamic>;
          return Container(
            margin: const EdgeInsets.fromLTRB(12, 0, 12, 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppTheme.background, borderRadius: BorderRadius.circular(12)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(agent['name'] as String,
                style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.forest)),
              if (agent['area'] != null) ...[
                const SizedBox(height: 2),
                Row(children: [
                  Icon(Icons.place_outlined, size: 11, color: AppTheme.muted),
                  const SizedBox(width: 3),
                  Text(agent['area'] as String, style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted)),
                ]),
              ],
              const SizedBox(height: 8),
              Row(children: [
                if (agent['whatsapp'] != null)
                  Expanded(child: GestureDetector(
                    onTap: () => widget.onWa(agent['whatsapp'] as String),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      decoration: BoxDecoration(color: AppTheme.whatsapp, borderRadius: BorderRadius.circular(100)),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        const Icon(Icons.phone, size: 13, color: Colors.white),
                        const SizedBox(width: 5),
                        Text('WhatsApp', style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
                      ]),
                    ),
                  )),
                if (agent['whatsapp'] != null && agent['email'] != null) const SizedBox(width: 8),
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

// ─── Standalone Testimoni page ────────────────────────────────────────────────

class _TestimoniPage extends StatefulWidget {
  const _TestimoniPage();

  @override
  State<_TestimoniPage> createState() => _TestimoniPageState();
}

class _TestimoniPageState extends State<_TestimoniPage> {
  String _filter = 'Semua';
  static const _crops = ['Semua', 'Durian', 'Padi', 'Sawit', 'Buah-buahan', 'Sayur-sayuran'];

  List<Map<String, dynamic>> get _shown => _filter == 'Semua'
      ? kTestimonials
      : kTestimonials.where((t) => t['crop'] == _filter).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.forest,
        foregroundColor: Colors.white,
        title: Text('Testimoni',
          style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [AppTheme.forest, AppTheme.primary],
                begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(children: [
              Container(width: 44, height: 44,
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), shape: BoxShape.circle),
                child: const Icon(Icons.format_quote, color: Colors.white, size: 24)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Apa Kata Mereka?',
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w800, color: Colors.white)),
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
              itemCount: _crops.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final f = _crops[i];
                final active = _filter == f;
                return GestureDetector(
                  onTap: () => setState(() => _filter = f),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                    decoration: BoxDecoration(
                      color: active ? AppTheme.forest : Colors.white,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: active ? AppTheme.forest : AppTheme.border),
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

          if (_shown.isEmpty)
            Center(child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text('Tiada testimoni untuk kategori ini.',
                style: GoogleFonts.poppins(fontSize: 12, color: AppTheme.muted))))
          else
            ..._shown.map((t) => Padding(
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
                        style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w800, color: AppTheme.primary))),
                    const SizedBox(width: 8),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(t['name'] as String,
                        style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.forest)),
                      Text(t['role'] as String,
                        style: GoogleFonts.poppins(fontSize: 10, color: AppTheme.muted)),
                    ]),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(100)),
                      child: Text(t['crop'] as String,
                        style: GoogleFonts.poppins(fontSize: 9, fontWeight: FontWeight.w700, color: AppTheme.primary))),
                  ]),
                ]),
              ),
            )),
        ]),
      ),
    );
  }
}

// ─── Standalone FAQ page ──────────────────────────────────────────────────────

class _FaqPage extends StatelessWidget {
  const _FaqPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.forest,
        foregroundColor: Colors.white,
        title: Text('Soalan Lazim (FAQ)',
          style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppTheme.forest, borderRadius: BorderRadius.circular(20)),
            child: Row(children: [
              Container(width: 44, height: 44,
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), shape: BoxShape.circle),
                child: const Icon(Icons.help_outline, color: Colors.white, size: 22)),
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
      ),
    );
  }
}

class _FaqItem extends StatefulWidget {
  final String q, a;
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
            Icon(_open ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, size: 18, color: AppTheme.muted),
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

// ─── Shared widget classes ────────────────────────────────────────────────────

class _QuickAction extends StatelessWidget {
  final dynamic icon;
  final String label;
  final Color color, bgColor;
  final VoidCallback onTap;
  final bool isFa;

  const _QuickAction({
    required this.icon, required this.label,
    required this.color, required this.bgColor,
    required this.onTap, this.isFa = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.border.withOpacity(0.6)),
          boxShadow: [AppTheme.shadowCard],
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
            child: isFa
              ? Center(child: FaIcon(icon as IconData, color: color, size: 18))
              : Icon(icon as IconData, color: color, size: 18),
          ),
          const SizedBox(height: 5),
          Text(label,
            style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700, color: AppTheme.forest)),
        ]),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _NavLink({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, size: 17, color: AppTheme.primary),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(label,
            style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.forest))),
          Icon(Icons.chevron_right, size: 18, color: AppTheme.muted),
        ]),
      ),
    );
  }
}

class _OfficeCard extends StatelessWidget {
  final Map<String, dynamic> office;
  const _OfficeCard({required this.office});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border.withOpacity(0.6)),
        boxShadow: [AppTheme.shadowCard],
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(Icons.location_on_outlined, color: AppTheme.primary, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(office['name'] as String,
            style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w800, color: AppTheme.forest)),
          const SizedBox(height: 4),
          Text(office['address'] as String,
            style: GoogleFonts.poppins(fontSize: 11, color: AppTheme.muted, height: 1.4)),
          const SizedBox(height: 6),
          Wrap(spacing: 6, runSpacing: 6,
            children: (office['phones'] as List<String>).map((ph) => GestureDetector(
              onTap: () => launchUrl(
                Uri.parse('tel:${ph.replaceAll(' ', '')}'),
                mode: LaunchMode.externalApplication),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: AppTheme.secondary, borderRadius: BorderRadius.circular(100)),
                child: Text(ph,
                  style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w700, color: AppTheme.forest)),
              ),
            )).toList(),
          ),
        ])),
      ]),
    );
  }
}

class _SocialBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _SocialBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), shape: BoxShape.circle),
        child: Center(child: FaIcon(icon, color: Colors.white, size: 17)),
      ),
    );
  }
}

class _ShopeeSocialBtn extends StatelessWidget {
  final VoidCallback onTap;
  const _ShopeeSocialBtn({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40, height: 40,
        decoration: const BoxDecoration(
          color: Color(0xFFEE4D2D), // Shopee orange
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text('S',
            style: GoogleFonts.poppins(
              fontSize: 18, fontWeight: FontWeight.w800,
              color: Colors.white)),
        ),
      ),
    );
  }
}
