import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:teknoganik_hijau_app/core/theme.dart';
import 'package:teknoganik_hijau_app/core/constants.dart';

class AgentsScreen extends StatefulWidget {
  const AgentsScreen({super.key});

  @override
  State<AgentsScreen> createState() => _AgentsScreenState();
}

class _AgentsScreenState extends State<AgentsScreen> {
  String _activeState = 'Semua';
  String? _expandedKey;

  int get _totalAgents =>
      kAgents.fold(0, (sum, g) => sum + (g['agents'] as List).length);

  List<Map<String, dynamic>> get _displayed => _activeState == 'Semua'
      ? List<Map<String, dynamic>>.from(kAgents)
      : kAgents
          .where((g) => g['state'] == _activeState)
          .map((g) => Map<String, dynamic>.from(g))
          .toList();

  Future<void> _openWhatsApp(String number) async {
    final uri = Uri.parse('https://wa.me/$number');
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tidak dapat membuka WhatsApp')),
        );
      }
    }
  }

  Future<void> _openEmail(String email) async {
    final uri = Uri(scheme: 'mailto', path: email);
    if (!await launchUrl(uri)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Tidak dapat membuka aplikasi emel')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final stateNames = ['Semua', ...kAgents.map((g) => g['state'] as String)];

    return Column(
      children: [
        // Hero banner
        Container(
          width: double.infinity,
          color: AppTheme.forest,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'RANGKAIAN EJEN',
                style: GoogleFonts.poppins(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: Colors.white.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Ejen Kami',
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              Text(
                '$_totalAgents ejen rasmi merentasi seluruh Malaysia',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _StatBadge(value: '$_totalAgents', label: 'Ejen'),
                  const SizedBox(width: 8),
                  _StatBadge(value: '${kAgents.length}', label: 'Negeri'),
                  const SizedBox(width: 8),
                  _StatBadge(value: '2 Zon', label: 'Semenanjung + Borneo'),
                ],
              ),
            ],
          ),
        ),

        // State filter chips
        Container(
          color: AppTheme.background,
          child: Column(
            children: [
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  itemCount: stateNames.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 6),
                  itemBuilder: (_, i) {
                    final name = stateNames[i];
                    final active = _activeState == name;
                    return GestureDetector(
                      onTap: () => setState(() {
                        _activeState = name;
                        _expandedKey = null;
                      }),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: active ? AppTheme.forest : AppTheme.secondary,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          name,
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: active ? Colors.white : AppTheme.forest,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Divider(height: 1, color: AppTheme.border.withOpacity(0.6)),
            ],
          ),
        ),

        // Agent list
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
            itemCount: _displayed.length + 1, // +1 for CTA at bottom
            itemBuilder: (_, groupIdx) {
              if (groupIdx == _displayed.length) {
                return _BecomAgentCta(onTap: () => _openWhatsApp('601111992347'));
              }
              final group = _displayed[groupIdx];
              final stateName = group['state'] as String;
              final agents = List<Map<String, dynamic>>.from(group['agents'] as List);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (groupIdx > 0) const SizedBox(height: 16),
                  // State header
                  Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.people_outline, size: 16, color: AppTheme.primary),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          stateName,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.forest,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppTheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          '${agents.length} ejen',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Agent cards
                  ...agents.asMap().entries.map((e) {
                    final idx = e.key;
                    final agent = e.value;
                    final key = '$stateName-$idx';
                    final isOpen = _expandedKey == key;
                    final hasWa = agent['whatsapp'] != null;
                    final hasEmail = agent['email'] != null;
                    final hasAddress = agent['address'] != null;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: AppTheme.cardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppTheme.border.withOpacity(0.6)),
                        boxShadow: [AppTheme.shadowCard],
                      ),
                      child: Column(
                        children: [
                          // Name row
                          Padding(
                            padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        agent['name'] as String,
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppTheme.forest,
                                        ),
                                      ),
                                      Text(
                                        agent['area'] as String,
                                        style: GoogleFonts.poppins(
                                          fontSize: 10,
                                          color: AppTheme.muted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (hasAddress)
                                  GestureDetector(
                                    onTap: () => setState(() =>
                                        _expandedKey = isOpen ? null : key),
                                    child: Padding(
                                      padding: const EdgeInsets.all(4),
                                      child: Icon(
                                        isOpen
                                            ? Icons.keyboard_arrow_up
                                            : Icons.keyboard_arrow_down,
                                        size: 20,
                                        color: AppTheme.muted,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          // Contact buttons
                          if (hasWa || hasEmail)
                            Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  top: BorderSide(color: AppTheme.border.withOpacity(0.4)),
                                ),
                              ),
                              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                              child: Row(
                                children: [
                                  if (hasWa)
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () => _openWhatsApp(agent['whatsapp'] as String),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(vertical: 8),
                                          decoration: BoxDecoration(
                                            color: AppTheme.whatsapp,
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              const FaIcon(FontAwesomeIcons.whatsapp,
                                                  color: Colors.white, size: 13),
                                              const SizedBox(width: 5),
                                              Text(
                                                'WhatsApp',
                                                style: GoogleFonts.poppins(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  if (hasWa && hasEmail) const SizedBox(width: 8),
                                  if (hasEmail)
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () => _openEmail(agent['email'] as String),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(vertical: 8),
                                          decoration: BoxDecoration(
                                            color: AppTheme.background,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(color: AppTheme.border),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(Icons.mail_outline,
                                                  size: 14, color: AppTheme.forest),
                                              const SizedBox(width: 5),
                                              Text(
                                                'Emel',
                                                style: GoogleFonts.poppins(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppTheme.forest,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),

                          // Expandable address
                          if (isOpen && hasAddress)
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                border: Border(
                                  top: BorderSide(color: AppTheme.border.withOpacity(0.4)),
                                ),
                                color: AppTheme.secondary.withOpacity(0.4),
                                borderRadius: const BorderRadius.vertical(
                                  bottom: Radius.circular(16),
                                ),
                              ),
                              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.location_on_outlined,
                                      size: 14, color: AppTheme.primary),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      agent['address'] as String,
                                      style: GoogleFonts.poppins(
                                        fontSize: 10,
                                        color: AppTheme.muted,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    );
                  }),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String value;
  final String label;
  const _StatBadge({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 8,
                color: Colors.white.withOpacity(0.6),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _BecomAgentCta extends StatelessWidget {
  final VoidCallback onTap;
  const _BecomAgentCta({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.forest,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Text(
            'BERMINAT?',
            style: GoogleFonts.poppins(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
              color: Colors.white.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Jadi Ejen Kami',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Sertai rangkaian ejen PowerGRO seluruh Malaysia dan mulakan perniagaan anda.',
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: Colors.white.withOpacity(0.7),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: AppTheme.amberCta,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const FaIcon(FontAwesomeIcons.whatsapp,
                      color: Color(0xFF3E2000), size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'Daftar Melalui WhatsApp',
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.amberCtaFg,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
