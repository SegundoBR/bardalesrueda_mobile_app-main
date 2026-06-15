import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/presentation/theme/theme.dart';
import 'package:mobile_app/ui/core/services/voice_service.dart';
import 'package:mobile_app/ui/cubit/generic_cubit.dart';
import 'package:mobile_app/ui/pages/onboarding/view/onboarding_view.dart';
import 'package:mobile_app/ui/widgets/custom_app_bar.dart';

import '../cubit/diagnostic_evaluation_result_cubit.dart';

class DiagnosticEvaluationResultContent extends StatefulWidget {
  const DiagnosticEvaluationResultContent({super.key});

  @override
  State<DiagnosticEvaluationResultContent> createState() =>
      _DiagnosticEvaluationResultContentState();
}

class _DiagnosticEvaluationResultContentState
    extends State<DiagnosticEvaluationResultContent> {
  late final VoiceService _voiceService;
  String? _lastSpokenMessage;
  int _speechSequence = 0;

  @override
  void initState() {
    super.initState();
    _voiceService = context.read<VoiceService>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      final state = context.read<DiagnosticEvaluationResultCubit>().state;
      unawaited(_speakResult(state, force: true, withDelay: true));
    });
  }

  @override
  void dispose() {
    _speechSequence++;
    unawaited(_voiceService.stop());
    super.dispose();
  }

  Future<void> _speakResult(
    DiagnosticEvaluationResultState state, {
    bool force = false,
    bool withDelay = false,
  }) async {
    final user = context.read<GenericCubit>().state.user;
    final fullName = _getFullName(user?.firstName ?? '', user?.lastName ?? '');
    final points = state.points.toInt();
    final total = state.totalQuestions;
    final percentage = state.percentage.toStringAsFixed(1);
    final sequence = ++_speechSequence;

    final message =
        'Resultado de su examen. $fullName. Puntaje obtenido: $points de $total. Porcentaje: $percentage por ciento. Para volver a la pantalla de inicio, da doble toque en cualquier parte de la pantalla.';

    if (!force && _lastSpokenMessage == message) {
      return;
    }

    _lastSpokenMessage = message;

    if (withDelay) {
      await Future<void>.delayed(const Duration(milliseconds: 450));
    }

    if (!mounted || sequence != _speechSequence) {
      return;
    }

    await _voiceService.stop();

    if (!mounted || sequence != _speechSequence) {
      return;
    }

    await _voiceService.speak(message);
  }

  static const Color _strongText = Color(0xFF1F2937);
  static const Color _mediumText = Color(0xFF475569);
  static const Color _mutedText = Color(0xFF64748B);

  String _getFullName(String firstName, String lastName) {
    final fullName = '$firstName $lastName'.trim();
    return fullName.isEmpty ? 'Estudiante' : fullName;
  }

  String _getFeedback(double percentage) {
    if (percentage >= 80) {
      return 'Excelente trabajo, seguiste muy bien la evaluacion.';
    }
    if (percentage >= 60) {
      return 'Buen trabajo, vas por buen camino. Sigue practicando.';
    }
    return 'Buen esfuerzo. Con un poco mas de practica lo lograras.';
  }

  String _getTitle(double percentage, String fullName) {
    if (percentage >= 80) {
      return 'Felicitaciones';
    }
    if (percentage >= 60) {
      return 'Muy bien';
    }
    return 'Sigue adelante';
  }

  void _goToOnboarding(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const OnboardingView()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final styles = context.styles;
    final user = context.select((GenericCubit cubit) => cubit.state.user);
    final fullName = _getFullName(user?.firstName ?? '', user?.lastName ?? '');

    return BlocConsumer<
      DiagnosticEvaluationResultCubit,
      DiagnosticEvaluationResultState
    >(
      listener: (context, state) {
        unawaited(_speakResult(state, withDelay: true));
      },
      builder: (context, state) {
        final percentage = state.percentage;
        final title = _getTitle(percentage, fullName);
        final feedback = _getFeedback(percentage);

        return LayoutBuilder(
          builder: (context, constraints) {
            final isCompact = constraints.maxHeight < 700;
            final scoreSize = isCompact ? 64.0 : 78.0;
            final percentageSize = isCompact ? 24.0 : 30.0;
            final cardRadius = isCompact ? 24.0 : 28.0;
            final actionHint =
                'Esta pantalla muestra el resultado de su examen. Para volver a la pantalla de inicio, da doble toque en cualquier parte de la pantalla.';

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onDoubleTap: () => _goToOnboarding(context),
              child: Column(
                children: [
                  CustomAppBar(title: 'Resultado de su examen'),

                  Expanded(
                    child: Semantics(
                      button: true,
                      label: actionHint,
                      child: Padding(
                        padding: EdgeInsetsGeometry.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.fromLTRB(
                                isCompact ? 16 : 18,
                                isCompact ? 14 : 16,
                                isCompact ? 16 : 18,
                                isCompact ? 14 : 16,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: isCompact ? 44 : 50,
                                    height: isCompact ? 44 : 50,
                                    decoration: BoxDecoration(
                                      color: AppColors.primaryLight,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.emoji_events_rounded,
                                      color: AppColors.primary,
                                      size: isCompact ? 24 : 28,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          title,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: styles.titleMedium.copyWith(
                                            color: _strongText,
                                            fontSize: isCompact ? 20 : 22,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          fullName,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: styles.bodyMedium.copyWith(
                                            color: _mediumText,
                                            fontSize: isCompact ? 13 : 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: isCompact ? 14 : 18),
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.fromLTRB(
                                isCompact ? 18 : 22,
                                isCompact ? 20 : 26,
                                isCompact ? 18 : 22,
                                isCompact ? 18 : 24,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(cardRadius),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.06),
                                    blurRadius: 16,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    'Resultado de su examen',
                                    textAlign: TextAlign.center,
                                    style: styles.bodyLarge.copyWith(
                                      color: _mediumText,
                                      fontSize: isCompact ? 18 : 22,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  Text(
                                    '${state.points.toInt()}/${state.totalQuestions}',
                                    style: styles.heroTitle.copyWith(
                                      color: AppColors.primary,
                                      fontSize: scoreSize,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '${percentage.toStringAsFixed(1)}%',
                                    style: styles.titleMedium.copyWith(
                                      color: _strongText,
                                      fontSize: percentageSize,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(999),
                                    child: LinearProgressIndicator(
                                      minHeight: 12,
                                      value: state.totalQuestions == 0
                                          ? 0
                                          : (state.points /
                                                    state.totalQuestions)
                                                .clamp(0, 1),
                                      backgroundColor:
                                          AppColors.backgroundSecondary,
                                      valueColor:
                                          const AlwaysStoppedAnimation<Color>(
                                            AppColors.primary,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Text(
                                    feedback,
                                    textAlign: TextAlign.center,
                                    style: styles.bodyMedium.copyWith(
                                      color: _mutedText,
                                      fontSize: isCompact ? 14 : 15,
                                      fontWeight: FontWeight.w600,
                                      height: 1.25,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            Text(
                              'Da doble toque en la pantalla para volver al inicio',
                              textAlign: TextAlign.center,
                              style: styles.bodyLarge.copyWith(
                                color: _mutedText,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
