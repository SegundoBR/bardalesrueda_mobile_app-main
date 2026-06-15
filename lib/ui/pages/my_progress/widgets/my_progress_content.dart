import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/exceptions/status_page_value.dart';
import 'package:mobile_app/domain/models/history/exam_attempt_model.dart';
import 'package:mobile_app/presentation/theme/theme.dart';
import 'package:mobile_app/ui/core/services/voice_service.dart';
import 'package:mobile_app/ui/pages/my_progress/cubit/my_progress_cubit.dart';
import 'package:mobile_app/ui/widgets/custom_app_bar.dart';
import 'package:mobile_app/ui/widgets/empty_view.dart';
import 'package:mobile_app/ui/widgets/status_widget.dart';

import '../../my_progress_detail/view/my_progress_detail_view.dart';

class MyProgressContent extends StatefulWidget {
  const MyProgressContent({super.key});

  @override
  State<MyProgressContent> createState() => _MyProgressContentState();
}

class _MyProgressContentState extends State<MyProgressContent> {
  late final PageController _pageController;
  late final VoiceService _voiceService;

  int _currentPage = 0;
  String? _lastAnnouncedAttemptId;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.93);
    _voiceService = context.read<VoiceService>();
  }

  @override
  void dispose() {
    unawaited(_voiceService.stop());
    _pageController.dispose();
    super.dispose();
  }

  void _openDetail(ExamAttemptModel item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MyProgressDetailView(examenId: item.id),
      ),
    );
  }

  String _typeLabel(String attemptType) {
    return attemptType == 'DIAGNOSTIC' ? 'Diagnóstico' : 'Reforzamiento';
  }

  DateTime? _parseDateTime(String raw) {
    final value = raw.trim();
    if (value.isEmpty) {
      return null;
    }

    try {
      return DateTime.parse(value).toLocal();
    } catch (_) {
      return null;
    }
  }

  String _twoDigits(int value) => value.toString().padLeft(2, '0');

  String _displayDateTime(ExamAttemptModel item) {
    final raw =
        (item.completedAt != null && item.completedAt!.trim().isNotEmpty)
        ? item.completedAt!
        : item.startedAt;
    final date = _parseDateTime(raw);
    if (date == null) {
      return 'Fecha y hora: no disponible';
    }

    final day = _twoDigits(date.day);
    final month = _twoDigits(date.month);
    final year = date.year;
    final hour = _twoDigits(date.hour);
    final minute = _twoDigits(date.minute);
    return 'Fecha y hora: $day/$month/$year $hour:$minute';
  }

  String _speechDateTime(ExamAttemptModel item) {
    final raw =
        (item.completedAt != null && item.completedAt!.trim().isNotEmpty)
        ? item.completedAt!
        : item.startedAt;
    final date = _parseDateTime(raw);
    if (date == null) {
      return 'Fecha y hora no disponibles.';
    }

    final day = _twoDigits(date.day);
    final month = _twoDigits(date.month);
    final year = date.year;
    final hour = _twoDigits(date.hour);
    final minute = _twoDigits(date.minute);
    return 'Fecha $day del mes $month del año $year. Hora $hour con $minute minutos.';
  }

  Future<void> _announceItem(
    ExamAttemptModel item,
    int index,
    int total,
  ) async {
    if (!mounted) {
      return;
    }

    _lastAnnouncedAttemptId = item.id;

    final message =
        'Elemento ${index + 1} de $total. ${item.title}. Tipo ${_typeLabel(item.attemptType)}. '
        'Puntaje ${item.score} de ${item.totalQuestions}. '
        '${_speechDateTime(item)} '
        'Para ir al detalle de este elemento, da doble toque en la tarjeta.';

    await _voiceService.speak(message);
  }

  void _syncCurrentPage(List<ExamAttemptModel> history) {
    if (history.isEmpty) {
      _currentPage = 0;
      _lastAnnouncedAttemptId = null;
      return;
    }

    if (_currentPage >= history.length) {
      _currentPage = history.length - 1;
    }

    final currentItem = history[_currentPage];
    if (_lastAnnouncedAttemptId == currentItem.id) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || history.isEmpty) {
        return;
      }

      unawaited(
        _announceItem(history[_currentPage], _currentPage, history.length),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MyProgressCubit, MyProgressState>(
      listener: (context, state) {
        if (state.status != StatusPage.success || state.history.isEmpty) {
          return;
        }

        _syncCurrentPage(state.history);
      },
      builder: (context, state) {
        return Column(
          children: [
            CustomAppBar(title: 'Mi Progreso'),

            Expanded(
              child: StatusWidget(
                status: state.status,
                onRefresh: () => context.read<MyProgressCubit>().getHistory(),
                childEmpty: const EmptyView(
                  title: 'Sin historial todavía',
                  subtitle:
                      'Cuando completes exámenes, verás tu progreso aquí.',
                  icon: Icons.history_toggle_off,
                ),
                childLoading: const Center(child: CircularProgressIndicator()),
                child: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        padEnds: false,
                        itemCount: state.history.length,
                        onPageChanged: (index) {
                          setState(() => _currentPage = index);
                          unawaited(
                            _announceItem(
                              state.history[index],
                              index,
                              state.history.length,
                            ),
                          );
                        },
                        itemBuilder: (context, index) {
                          final item = state.history[index];
                          return Padding(
                            padding: EdgeInsets.fromLTRB(
                              index == 0 ? 16 : 8,
                              8,
                              index == state.history.length - 1 ? 16 : 8,
                              20,
                            ),
                            child: _HistoryItemCard(
                              item: item,
                              isActive: index == _currentPage,
                              onDoubleTap: () => _openDetail(item),
                              dateTimeText: _displayDateTime(item),
                            ),
                          );
                        },
                      ),
                    ),
                    if (state.history.length > 1)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            state.history.length,
                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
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
          ],
        );
      },
    );
  }
}

class _HistoryItemCard extends StatelessWidget {
  const _HistoryItemCard({
    required this.item,
    required this.onDoubleTap,
    required this.dateTimeText,
    required this.isActive,
  });

  final ExamAttemptModel item;
  final VoidCallback onDoubleTap;
  final String dateTimeText;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final styles = context.styles;

    final isDiagnostic = item.attemptType == 'DIAGNOSTIC';

    final statusColor = item.completed
        ? const Color(0xFF16A34A)
        : const Color(0xFFF59E0B);

    return AnimatedScale(
      scale: isActive ? 1 : 0.96,
      duration: const Duration(milliseconds: 220),
      child: GestureDetector(
        onDoubleTap: onDoubleTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isActive
                  ? AppColors.primary.withValues(alpha: 0.22)
                  : AppColors.borderSubtle,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item.title,
                      style: styles.bodyLarge.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                isDiagnostic ? 'Tipo: Diagnóstico' : 'Tipo: Reforzamiento',
                style: styles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Puntaje: ${item.score} / ${item.totalQuestions}',
                style: styles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Porcentaje: ${item.percentage.toStringAsFixed(1)}%',
                style: styles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                dateTimeText,
                style: styles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: _toProgress(item.percentage),
                  minHeight: 8,
                  backgroundColor: AppColors.backgroundSecondary,
                  valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Doble toque para ver el detalle de este elemento',
                style: styles.bodySmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _toProgress(double percentage) {
    final normalized = percentage / 100;
    if (normalized < 0) return 0;
    if (normalized > 1) return 1;
    return normalized;
  }
}
