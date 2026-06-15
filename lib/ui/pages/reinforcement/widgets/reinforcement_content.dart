import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/exceptions/status_page_value.dart';
import 'package:mobile_app/presentation/theme/theme.dart';
import 'package:mobile_app/ui/core/services/voice_service.dart';
import 'package:mobile_app/ui/pages/diagnostic_evaluation/view/diagnostic_evaluation_view.dart';
import 'package:mobile_app/ui/pages/reinforcement/cubit/reinforcement_cubit.dart';
import 'package:mobile_app/ui/widgets/custom_app_bar.dart';
import 'package:mobile_app/ui/widgets/empty_view.dart';
import 'package:mobile_app/ui/widgets/status_widget.dart';

class ReinforcementContent extends StatefulWidget {
  const ReinforcementContent({super.key});

  @override
  State<ReinforcementContent> createState() => _ReinforcementContentState();
}

class _ReinforcementContentState extends State<ReinforcementContent> {
  late final PageController _pageController;
  late final VoiceService _voiceService;
  int _currentPage = 0;
  String? _lastAnnouncedExamId;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.92);
    _voiceService = VoiceService();
  }

  @override
  void dispose() {
    unawaited(_voiceService.stop());
    _voiceService.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _announceExam(ReinforcementExamItem exam) async {
    if (!mounted) {
      return;
    }

    _lastAnnouncedExamId = exam.id;
    // Cambio semántico en la instrucción por voz para estudiantes con ceguera total
    await _voiceService.speak(
      'Actividad de reforzamiento disponible. Tema: ${exam.title}. Nivel de exigencia: ${exam.difficulty}. Para iniciar la actividad de práctica, da doble toque en cualquier parte de la tarjeta.',
    );
  }

  void _syncCurrentPage(List<ReinforcementExamItem> exams) {
    if (exams.isEmpty) {
      _currentPage = 0;
      _lastAnnouncedExamId = null;
      return;
    }

    if (_currentPage >= exams.length) {
      _currentPage = exams.length - 1;
    }

    final currentExam = exams[_currentPage];
    if (_lastAnnouncedExamId == currentExam.id) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || exams.isEmpty) {
        return;
      }
      unawaited(_announceExam(exams[_currentPage]));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReinforcementCubit, ReinforcementState>(
      listener: (context, state) {
        if (state.status != StatusPage.success || state.exams.isEmpty) {
          return;
        }
        _syncCurrentPage(state.exams);
      },
      builder: (context, state) {
        return Column(
          children: [
            // Cambio de título visual en el AppBar principal
            const CustomAppBar(title: 'Actividades de reforzamiento'),

            Expanded(
              child: StatusWidget(
                status: state.status,
                onRefresh: () => context.read<ReinforcementCubit>().getExams(),
                childEmpty: const EmptyView(
                  title: 'Sin actividades asignadas',
                  subtitle: 'Completa primero tu evaluación diagnóstica para que el sistema inteligente genere tus actividades de reforzamiento.',
                  icon: Icons.assignment_turned_in_outlined,
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.backgroundSecondary,
                        AppColors.background,
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
                        child: _ReinforcementHero(
                          currentPage: _currentPage,
                          total: state.exams.length,
                        ),
                      ),
                      Expanded(
                        child: PageView.builder(
                          controller: _pageController,
                          padEnds: false,
                          onPageChanged: (index) {
                            setState(() => _currentPage = index);
                            unawaited(_announceExam(state.exams[index]));
                          },
                          itemCount: state.exams.length,
                          itemBuilder: (context, index) {
                            final exam = state.exams[index];
                            return Padding(
                              padding: EdgeInsets.fromLTRB(
                                index == 0 ? 16 : 8,
                                8,
                                index == state.exams.length - 1 ? 16 : 8,
                                20,
                              ),
                              child: _ExamCard(
                                exam: exam,
                                index: index,
                                total: state.exams.length,
                                isActive: index == _currentPage,
                              ),
                            );
                          },
                        ),
                      ),
                      if (state.exams.length > 1)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              state.exams.length,
                                  (index) => AnimatedContainer(
                                duration: const Duration(milliseconds: 220),
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                height: 8,
                                width: index == _currentPage ? 24 : 8,
                                decoration: BoxDecoration(
                                  color: index == _currentPage
                                      ? AppColors.primary
                                      : AppColors.borderProminent,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ReinforcementHero extends StatelessWidget {
  const _ReinforcementHero({required this.currentPage, required this.total});

  final int currentPage;
  final int total;

  @override
  Widget build(BuildContext context) {
    final styles = context.styles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            total == 0
                ? 'Sin actividades recomendadas'
                : 'Actividad ${currentPage + 1} de $total',
            style: styles.bodySmall.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'La tarjeta actual contiene una actividad adaptada para tu perfil. Da doble toque sobre ella para iniciar los ejercicios.',
          style: styles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _ExamCard extends StatelessWidget {
  const _ExamCard({
    required this.exam,
    required this.index,
    required this.total,
    required this.isActive,
  });

  final ReinforcementExamItem exam;
  final int index;
  final int total;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final styles = context.styles;

    return Center(
      child: AnimatedScale(
        scale: isActive ? 1 : 0.96,
        duration: const Duration(milliseconds: 220),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onDoubleTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DiagnosticEvaluationView(examId: exam.id),
                ),
              );
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: isActive
                      ? AppColors.primary.withValues(alpha: 0.22)
                      : AppColors.borderSubtle,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(
                      alpha: isActive ? 0.10 : 0.04,
                    ),
                    blurRadius: isActive ? 28 : 16,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.psychology_alt_rounded,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Actividad personalizada',
                              style: styles.bodySmall.copyWith(
                                color: AppColors.textTertiary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${index + 1}/$total',
                              style: styles.bodySmall.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    exam.title,
                    style: styles.titleMedium.copyWith(
                      fontWeight: FontWeight.w900,
                      color: AppColors.textPrimary,
                      height: 1.05,
                    ),
                  ),
                  if (exam.description.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      exam.description,
                      style: styles.bodyLarge.copyWith(
                        color: AppColors.textSecondary,
                        height: 1.35,
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _Pill(
                        text: exam.topicName.isEmpty
                            ? 'Matemáticas'
                            : exam.topicName,
                      ),
                      _Pill(text: 'Dificultad: ${exam.difficulty}'),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.volume_up_rounded,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Audio-asistencia habilitada',
                                style: styles.bodyMedium.copyWith(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Interacción táctil y comandos de voz activos.',
                                style: styles.bodySmall.copyWith(
                                  color: AppColors.textSecondary,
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
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final styles = context.styles;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: styles.bodySmall.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}