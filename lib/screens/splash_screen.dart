import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teknoganik_hijau_app/core/theme.dart';
import 'package:teknoganik_hijau_app/screens/main_navigation.dart';

// ─── Splash entry point ───────────────────────────────────────────────────────

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {

  // Stage controllers
  late final AnimationController _bgCtrl;       // background gradient fade-in
  late final AnimationController _ringCtrl;      // spinning outer ring
  late final AnimationController _logoCtrl;      // logo pop + scale
  late final AnimationController _textCtrl;      // staggered text slide-up
  late final AnimationController _barCtrl;       // shimmer loader bar
  late final AnimationController _particleCtrl;  // particle drift

  // Derived animations
  late final Animation<double> _bgFade;
  late final Animation<double> _ringRotate;
  late final Animation<double> _ringFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<Offset> _title1Slide;
  late final Animation<double>  _title1Fade;
  late final Animation<Offset> _title2Slide;
  late final Animation<double>  _title2Fade;
  late final Animation<Offset> _taglineSlide;
  late final Animation<double>  _taglineFade;
  late final Animation<double> _barValue;

  @override
  void initState() {
    super.initState();

    // ── Background ──────────────────────────────────────────────────────────
    _bgCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _bgFade = CurvedAnimation(parent: _bgCtrl, curve: Curves.easeIn);

    // ── Ring ────────────────────────────────────────────────────────────────
    _ringCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 2800))
      ..repeat();
    _ringRotate = Tween<double>(begin: 0, end: 2 * math.pi).animate(_ringCtrl);
    _ringFade  = CurvedAnimation(parent: _ringCtrl, curve: const Interval(0, 0.3, curve: Curves.easeIn));

    // ── Logo ────────────────────────────────────────────────────────────────
    _logoCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _logoScale = Tween<double>(begin: 0.4, end: 1.0)
        .animate(CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut));
    _logoFade = CurvedAnimation(parent: _logoCtrl, curve: Curves.easeIn);

    // ── Text stagger ────────────────────────────────────────────────────────
    _textCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _title1Slide = Tween<Offset>(begin: const Offset(0, 0.6), end: Offset.zero)
        .animate(CurvedAnimation(parent: _textCtrl,
            curve: const Interval(0.0, 0.55, curve: Curves.easeOut)));
    _title1Fade = CurvedAnimation(parent: _textCtrl,
        curve: const Interval(0.0, 0.45, curve: Curves.easeIn));
    _title2Slide = Tween<Offset>(begin: const Offset(0, 0.7), end: Offset.zero)
        .animate(CurvedAnimation(parent: _textCtrl,
            curve: const Interval(0.15, 0.7, curve: Curves.easeOut)));
    _title2Fade = CurvedAnimation(parent: _textCtrl,
        curve: const Interval(0.15, 0.6, curve: Curves.easeIn));
    _taglineSlide = Tween<Offset>(begin: const Offset(0, 0.8), end: Offset.zero)
        .animate(CurvedAnimation(parent: _textCtrl,
            curve: const Interval(0.35, 0.9, curve: Curves.easeOut)));
    _taglineFade = CurvedAnimation(parent: _textCtrl,
        curve: const Interval(0.35, 0.8, curve: Curves.easeIn));

    // ── Loader bar ──────────────────────────────────────────────────────────
    _barCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));
    _barValue = CurvedAnimation(parent: _barCtrl, curve: Curves.easeInOut);

    // ── Particles ───────────────────────────────────────────────────────────
    _particleCtrl = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 3000))
      ..repeat(reverse: true);

    // ── Sequence ────────────────────────────────────────────────────────────
    _bgCtrl.forward();

    Future.delayed(const Duration(milliseconds: 250), () {
      if (mounted) _logoCtrl.forward();
    });
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) _textCtrl.forward();
    });
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) _barCtrl.forward();
    });

    // Navigate when bar completes
    Future.delayed(const Duration(milliseconds: 3200), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => const MainNavigation(),
            transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
            transitionDuration: const Duration(milliseconds: 500),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _bgCtrl.dispose();
    _ringCtrl.dispose();
    _logoCtrl.dispose();
    _textCtrl.dispose();
    _barCtrl.dispose();
    _particleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppTheme.forest,
      body: FadeTransition(
        opacity: _bgFade,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ── Deep forest gradient background ─────────────────────────────
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF0D2B1A),
                    Color(0xFF1A4D2E),
                    Color(0xFF0E3520),
                  ],
                  stops: [0, 0.55, 1],
                ),
              ),
            ),

            // ── Floating particles ──────────────────────────────────────────
            AnimatedBuilder(
              animation: _particleCtrl,
              builder: (_, __) => CustomPaint(
                painter: _ParticlePainter(_particleCtrl.value),
                size: size,
              ),
            ),

            // ── Subtle radial glow behind logo ──────────────────────────────
            Center(
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppTheme.primary.withValues(alpha: 0.18),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // ── Spinning dashed ring ─────────────────────────────────────────
            Center(
              child: AnimatedBuilder(
                animation: _ringCtrl,
                builder: (_, __) => FadeTransition(
                  opacity: _ringFade,
                  child: Transform.rotate(
                    angle: _ringRotate.value,
                    child: CustomPaint(
                      painter: _DashedRingPainter(
                        color: AppTheme.primary.withValues(alpha: 0.45),
                        dashCount: 24,
                        radius: 106,
                        strokeWidth: 2.5,
                      ),
                      size: const Size(212, 212),
                    ),
                  ),
                ),
              ),
            ),

            // ── Slow counter-rotating inner ring ────────────────────────────
            Center(
              child: AnimatedBuilder(
                animation: _ringCtrl,
                builder: (_, __) => Transform.rotate(
                  angle: -_ringRotate.value * 0.4,
                  child: CustomPaint(
                    painter: _DashedRingPainter(
                      color: AppTheme.amberCta.withValues(alpha: 0.25),
                      dashCount: 12,
                      radius: 80,
                      strokeWidth: 1.5,
                    ),
                    size: const Size(160, 160),
                  ),
                ),
              ),
            ),

            // ── Logo ─────────────────────────────────────────────────────────
            Center(
              child: AnimatedBuilder(
                animation: _logoCtrl,
                builder: (_, __) => FadeTransition(
                  opacity: _logoFade,
                  child: Transform.scale(
                    scale: _logoScale.value,
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.08),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.2), width: 1.5),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primary.withValues(alpha: 0.4),
                            blurRadius: 40,
                            spreadRadius: 8,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.eco,
                            size: 46,
                            color: AppTheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ── Text block (below logo) ──────────────────────────────────────
            Positioned(
              left: 32,
              right: 32,
              bottom: size.height * 0.26,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Line 1: TEKNOGANIK
                  SlideTransition(
                    position: _title1Slide,
                    child: FadeTransition(
                      opacity: _title1Fade,
                      child: Text(
                        'TEKNOGANIK',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 4,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ),
                  // Line 2: HIJAU (amber accent)
                  SlideTransition(
                    position: _title2Slide,
                    child: FadeTransition(
                      opacity: _title2Fade,
                      child: Text(
                        'HIJAU',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          color: AppTheme.amberCta,
                          letterSpacing: 4,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Tagline
                  SlideTransition(
                    position: _taglineSlide,
                    child: FadeTransition(
                      opacity: _taglineFade,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 5),
                        decoration: BoxDecoration(
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.2)),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          'POWERGRO · MALAYSIA',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withValues(alpha: 0.65),
                            letterSpacing: 2.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Loading bar ──────────────────────────────────────────────────
            Positioned(
              left: 48, right: 48,
              bottom: size.height * 0.12,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedBuilder(
                    animation: _barCtrl,
                    builder: (_, __) => Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: SizedBox(
                            height: 3,
                            child: LinearProgressIndicator(
                              value: _barValue.value,
                              backgroundColor: Colors.white.withValues(alpha: 0.12),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Color.lerp(
                                  AppTheme.primary,
                                  AppTheme.amberCta,
                                  _barValue.value,
                                )!,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _loadingLabel(_barValue.value),
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: Colors.white.withValues(alpha: 0.45),
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _loadingLabel(double v) {
    if (v < 0.3) return 'Memuatkan data produk…';
    if (v < 0.6) return 'Menyambung perkhidmatan…';
    if (v < 0.85) return 'Hampir siap…';
    return 'Selamat datang!';
  }
}

// ─── Custom painters ──────────────────────────────────────────────────────────

class _DashedRingPainter extends CustomPainter {
  final Color color;
  final int dashCount;
  final double radius;
  final double strokeWidth;

  const _DashedRingPainter({
    required this.color,
    required this.dashCount,
    required this.radius,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final angleStep = (2 * math.pi) / dashCount;
    final dashAngle = angleStep * 0.55;

    for (int i = 0; i < dashCount; i++) {
      final startAngle = i * angleStep;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        dashAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_DashedRingPainter old) =>
      old.color != color || old.dashCount != dashCount;
}

// ─── Floating particle painter ────────────────────────────────────────────────

class _ParticlePainter extends CustomPainter {
  final double t;
  static final _rng = math.Random(42);

  // Pre-compute stable particle seeds
  static final List<_Particle> _particles = List.generate(30, (i) {
    return _Particle(
      x: _rng.nextDouble(),
      y: _rng.nextDouble(),
      radius: 1.5 + _rng.nextDouble() * 3,
      speed: 0.08 + _rng.nextDouble() * 0.15,
      phase: _rng.nextDouble() * 2 * math.pi,
      drift: (_rng.nextDouble() - 0.5) * 0.04,
    );
  });

  _ParticlePainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in _particles) {
      final yOffset = math.sin(t * math.pi * 2 * p.speed + p.phase) * 0.06;
      final xOffset = math.cos(t * math.pi * 2 * p.speed * 0.7 + p.phase) * p.drift;
      final px = (p.x + xOffset) * size.width;
      final py = (p.y + yOffset) * size.height;
      final opacity = 0.08 + 0.15 * math.sin(t * math.pi * p.speed + p.phase).abs();

      canvas.drawCircle(
        Offset(px, py),
        p.radius,
        Paint()..color = Colors.white.withValues(alpha: opacity),
      );
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter old) => old.t != t;
}

class _Particle {
  final double x, y, radius, speed, phase, drift;
  const _Particle({
    required this.x,
    required this.y,
    required this.radius,
    required this.speed,
    required this.phase,
    required this.drift,
  });
}

