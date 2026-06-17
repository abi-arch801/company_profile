import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../home/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _introCtrl;
  late final AnimationController _floatCtrl;
  late final AnimationController _progressCtrl;
  bool _navigated = false;

  final List<String> _loadingTexts = const [
    'Menyiapkan dashboard...',
    'Memuat produk IPAL...',
    'Menyusun portfolio...',
    'Hampir selesai...',
  ];

  @override
  void initState() {
    super.initState();

    _introCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    )..forward();

    _floatCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);

    _progressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..forward();

    Future.delayed(const Duration(milliseconds: 3400), _goHome);
  }

  void _goHome() {
    if (_navigated || !mounted) return;
    _navigated = true;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const MainScreen(),
        transitionDuration: const Duration(milliseconds: 600),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.97, end: 1).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _introCtrl.dispose();
    _floatCtrl.dispose();
    _progressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final intro = CurvedAnimation(parent: _introCtrl, curve: Curves.easeOutCubic);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.heroGradient),
        child: Stack(
          children: [
            _animatedParticles(),
            _glow(),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(28, 24, 28, 28),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: FadeTransition(
                        opacity: intro,
                        // child: TextButton(
                        //   onPressed: _goHome,
                        //   child: Text(
                        //     'Lewati',
                        //     style: TextStyle(
                        //       color: Colors.white.withValues(alpha: 0.75),
                        //       fontWeight: FontWeight.w700,
                        //     ),
                        //   ),
                        // ),
                      ),
                    ),
                    const Spacer(),
                    _logo(),
                    const SizedBox(height: 34),
                    _text(),
                    const Spacer(),
                    _progress(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _glow() {
    return AnimatedBuilder(
      animation: _floatCtrl,
      builder: (_, __) {
        final v = sin(_floatCtrl.value * pi);
        return Positioned(
          top: 150 - (v * 18),
          left: -80,
          child: Container(
            width: 230,
            height: 230,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.045),
            ),
          ),
        );
      },
    );
  }

  Widget _animatedParticles() {
    final rnd = Random(12);
    final particles = List.generate(18, (i) {
      return (
        left: rnd.nextDouble(),
        top: rnd.nextDouble(),
        size: rnd.nextDouble() * 90 + 28,
        speed: rnd.nextDouble() * 18 + 8,
        opacity: rnd.nextDouble() * 0.04 + 0.025,
      );
    });

    return AnimatedBuilder(
      animation: _floatCtrl,
      builder: (_, __) {
        return Stack(
          children: particles.map((p) {
            final dy = sin((_floatCtrl.value * pi * 2) + p.left * 6) * p.speed;
            return Positioned(
              left: (MediaQuery.of(context).size.width * p.left) - 40,
              top: (MediaQuery.of(context).size.height * p.top) - 40 + dy,
              child: Container(
                width: p.size,
                height: p.size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: p.opacity),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _logo() {
    final scale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _introCtrl, curve: Curves.elasticOut),
    );

    return AnimatedBuilder(
      animation: Listenable.merge([_introCtrl, _floatCtrl]),
      builder: (_, __) {
        final floatY = sin(_floatCtrl.value * pi * 2) * 7;

        return Transform.translate(
          offset: Offset(0, floatY),
          child: Transform.scale(
            scale: scale.value,
            child: GestureDetector(
              onTap: () {
                _introCtrl.forward(from: 0.55);
              },
              child: Container(
                width: 116,
                height: 116,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.28),
                      blurRadius: 45,
                      offset: const Offset(0, 18),
                    ),
                  ],
                ),
                child: Center(
                  child: ShaderMask(
                    shaderCallback: (b) => AppColors.primaryGradient.createShader(b),
                    child: const Text(
                      'OTI',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 38,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _text() {
    final opacity = CurvedAnimation(
      parent: _introCtrl,
      curve: const Interval(0.35, 1, curve: Curves.easeOut),
    );

    return FadeTransition(
      opacity: opacity,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.25),
          end: Offset.zero,
        ).animate(opacity),
        child: Column(
          children: [
            const Text(
              'Ositech',
              style: TextStyle(
                color: Colors.white,
                fontSize: 44,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
                height: 1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppStrings.companyName,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.68),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
              ),
              child: Text(
                AppStrings.taglineShort,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _progress() {
  return AnimatedBuilder(
    animation: _progressCtrl,
    builder: (_, __) {
      final value = _progressCtrl.value;
      final percent = (value * 100).toInt();
      final index = min(
        (value * _loadingTexts.length).floor(),
        _loadingTexts.length - 1,
      );

      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.18),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  _loadingTexts[index],
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.82),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  '$percent%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Stack(
              children: [
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: value,
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(99),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withValues(alpha: 0.45),
                          blurRadius: 14,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
}