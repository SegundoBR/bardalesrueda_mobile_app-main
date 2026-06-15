import 'dart:async';

import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:mobile_app/presentation/theme/theme.dart';
import 'package:mobile_app/ui/core/services/voice_service.dart';
import 'package:mobile_app/ui/pages/diagnostic_evaluation/view/diagnostic_evaluation_view.dart';
import 'package:mobile_app/ui/pages/my_progress/view/my_progress_view.dart';
import 'package:mobile_app/ui/pages/reinforcement/view/reinforcement_view.dart';

class OnboardingContent extends StatefulWidget {
  const OnboardingContent({super.key});

  @override
  State<OnboardingContent> createState() => _OnboardingContentState();
}

class _OnboardingContentState extends State<OnboardingContent> {
  final PageController _controller = PageController();
  late final VoiceService _voiceService;
  int _currentPage = 0;
  String? _lastSpokenPage;

  @override
  void initState() {
    super.initState();
    _voiceService = VoiceService();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      unawaited(_announceCurrentPage(force: true));
    });
  }

  @override
  void dispose() {
    unawaited(_voiceService.stop());
    _voiceService.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _announceCurrentPage({bool force = false}) async {
    final payload = _voiceForPage(_currentPage);
    if (payload == null || payload.trim().isEmpty) {
      return;
    }

    if (!force && _lastSpokenPage == payload) {
      return;
    }

    _lastSpokenPage = payload;
    await _voiceService.speak(payload);
  }

  String? _voiceForPage(int page) {
    return switch (page) {
      0 =>
        'Modulo de Evaluacion Diagnostica. Dirige al modulo de evaluacion diagnostica. Para ingresar, toca dos veces la pantalla.',
      1 =>
        'Modulo de Refuerzo. Dirige a examenes de reforzamiento. Para ingresar, toca dos veces la pantalla.',
      2 =>
        'Mi Progreso. Dirige al historial de progreso. Para ingresar, toca dos veces la pantalla.',
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: PageView(
            controller: _controller,
            onPageChanged: (value) {
              setState(() => _currentPage = value);
              unawaited(_announceCurrentPage());
            },
            children: [
              _One(currentPage: _currentPage),
              _Two(currentPage: _currentPage),
              _Three(currentPage: _currentPage),
            ],
          ),
        ),

        _DotsIndicator(currentPage: _currentPage),
        const SizedBox(height: 6),
      ],
    );
  }
}

class _One extends StatelessWidget {
  const _One({required this.currentPage});

  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const DiagnosticEvaluationView(),
          ),
        );
      },
      child: _OnboardingSlide(
        icon: Iconsax.clipboard_text,
        title: 'Modulo de Evaluacion\nDiagnostica',
        description:
            'Lleva a la prueba diagnostica para detectar fortalezas y debilidades en contenidos matematicos. Toca dos veces la pantalla para ingresar.',
        destinationLabel: 'Dirige al Modulo de Evaluacion Diagnostica',
        currentPage: currentPage,
      ),
    );
  }
}

class _Two extends StatelessWidget {
  const _Two({required this.currentPage});

  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ReinforcementView()),
        );
      },
      child: _OnboardingSlide(
        icon: Iconsax.book,
        title: 'Modulo de Refuerzo',
        description:
            'Lleva a los examenes de reforzamiento con practicas y apoyo extra. Toca dos veces la pantalla para ingresar.',
        destinationLabel: 'Dirige a Examenes de reforzamiento',
        currentPage: currentPage,
      ),
    );
  }
}

class _Three extends StatelessWidget {
  const _Three({required this.currentPage});

  final int currentPage;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const MyProgressView()),
        );
      },
      child: _OnboardingSlide(
        icon: Iconsax.chart_1,
        title: 'Mi Progreso',
        description:
            'Lleva al historial y progreso del estudiante para revisar avances, temas dominados y pendientes. Toca dos veces la pantalla para ingresar.',
        destinationLabel: 'Dirige a Mi Progreso',
        currentPage: currentPage,
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({
    required this.icon,
    required this.title,
    required this.description,
    required this.destinationLabel,
    required this.currentPage,
  });

  final IconData icon;
  final String title;
  final String description;
  final String destinationLabel;
  final int currentPage;

  @override
  Widget build(BuildContext context) {
    final styles = context.styles;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxHeight < 760;
        final isVeryCompact = constraints.maxHeight < 700;
        final titleSize = isVeryCompact ? 26.0 : (isCompact ? 31.0 : 36.0);
        final bodySize = isVeryCompact ? 14.0 : (isCompact ? 16.0 : 18.0);
        final hintSize = isVeryCompact ? 15.0 : 17.0;
        final iconBox = isVeryCompact ? 118.0 : (isCompact ? 132.0 : 148.0);
        final horizontalPadding = isVeryCompact ? 16.0 : 22.0;
        final topGap = isVeryCompact ? 10.0 : 14.0;
        final titleGap = isVeryCompact ? 8.0 : 12.0;
        final bottomGap = isVeryCompact ? 8.0 : 12.0;

        return Padding(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            isVeryCompact ? 12 : 20,
            horizontalPadding,
            8,
          ),
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOut,
                height: iconBox,
                width: iconBox,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Icon(
                    icon,
                    color: AppColors.primary,
                    size: iconBox * 0.45,
                  ),
                ),
              ),
              SizedBox(height: topGap),
              Text(
                title,
                textAlign: TextAlign.center,
                style: styles.heroTitle.copyWith(
                  color: AppColors.diagnosticEmphasis,
                  fontSize: titleSize,
                  letterSpacing: 0.1,
                ),
              ),
              SizedBox(height: titleGap),
              Text(
                destinationLabel,
                textAlign: TextAlign.center,
                style: styles.bodySmall.copyWith(
                  color: AppColors.primary,
                  fontSize: bodySize * 0.9,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: isVeryCompact ? 6 : 8),
              Flexible(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      description,
                      textAlign: TextAlign.center,
                      maxLines: isVeryCompact ? 6 : 7,
                      overflow: TextOverflow.ellipsis,
                      style: styles.heroBody.copyWith(
                        color: AppColors.diagnosticBody,
                        fontSize: bodySize,
                        height: 1.22,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Toca la pantalla 2 veces para acceder',
                textAlign: TextAlign.center,
                style: styles.bodyLarge.copyWith(
                  color: AppColors.diagnosticBody,
                  fontSize: hintSize,
                ),
              ),
              SizedBox(height: bottomGap),
            ],
          ),
        );
      },
    );
  }
}

class _DotsIndicator extends StatelessWidget {
  const _DotsIndicator({required this.currentPage});

  final int currentPage;

  double _alignmentX() {
    final page = currentPage.clamp(0, 2);
    return switch (page) {
      0 => -1,
      1 => 0,
      _ => 1,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(3, (_) {
              return Container(
                width: 22,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.backgroundSecondary,
                  borderRadius: BorderRadius.circular(20),
                ),
              );
            }),
          ),
          AnimatedAlign(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeInOutCubic,
            alignment: Alignment(_alignmentX(), 0),
            child: Container(
              width: 24,
              height: 30,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.25),
                    blurRadius: 6,
                    offset: const Offset(0, 1),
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
