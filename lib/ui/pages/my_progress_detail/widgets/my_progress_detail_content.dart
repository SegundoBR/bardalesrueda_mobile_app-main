import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/models/history/history_detail_model.dart';
import 'package:mobile_app/presentation/theme/theme.dart';
import 'package:mobile_app/presentation/widgets/base_card.dart';
import 'package:mobile_app/ui/pages/my_progress_detail/cubit/my_progress_detail_cubit.dart';
import 'package:mobile_app/ui/widgets/custom_app_bar.dart';
import 'package:mobile_app/ui/widgets/empty_view.dart';
import 'package:mobile_app/ui/widgets/status_widget.dart';

class MyProgressDetailContent extends StatelessWidget {
  const MyProgressDetailContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyProgressDetailCubit, MyProgressDetailState>(
      builder: (context, state) {
        final detail = state.detail;

        return Column(
          children: [
            CustomAppBar(
              title: detail?.title.isNotEmpty == true
                  ? detail!.title
                  : 'Detalle de examen',
            ),
            Expanded(
              child: StatusWidget(
                status: state.status,
                onRefresh: () => context.read<MyProgressDetailCubit>().retry(),
                childEmpty: const EmptyView(
                  title: 'Sin respuestas registradas',
                  subtitle: 'Este intento no tiene respuestas para mostrar.',
                  icon: Icons.assignment_outlined,
                ),
                childLoading: const Center(child: CircularProgressIndicator()),
                child: detail == null
                    ? const SizedBox.shrink()
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                        children: [
                          _SummaryCard(detail: detail),
                          const SizedBox(height: 12),
                          ...detail.answers.asMap().entries.map(
                            (entry) => Padding(
                              padding: EdgeInsets.only(
                                bottom: entry.key == detail.answers.length - 1
                                    ? 0
                                    : 10,
                              ),
                              child: _AnsweredQuestionCard(
                                index: entry.key + 1,
                                answer: entry.value,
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

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.detail});

  final HistoryDetailModel detail;

  @override
  Widget build(BuildContext context) {
    final styles = context.styles;

    return BaseCard(
      padding: const EdgeInsets.all(14),
      shadowType: CardShadowType.low,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            detail.examTitle,
            style: styles.bodyLarge.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Tema: ${detail.topicName}',
            style: styles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Puntaje: ${detail.score} / ${detail.totalQuestions} (${detail.percentage.toStringAsFixed(1)}%)',
            style: styles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _AnsweredQuestionCard extends StatelessWidget {
  const _AnsweredQuestionCard({required this.index, required this.answer});

  final int index;
  final HistoryDetailAnswerModel answer;

  @override
  Widget build(BuildContext context) {
    final styles = context.styles;
    final isCorrect = answer.isCorrect;
    final statusColor = isCorrect
        ? const Color(0xFF16A34A)
        : const Color(0xFFDC2626);

    return BaseCard(
      padding: const EdgeInsets.all(14),
      shadowType: CardShadowType.low,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pregunta $index',
            style: styles.bodyMedium.copyWith(
              color: AppColors.textTertiary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            answer.questionText,
            style: styles.bodyLarge.copyWith(
              color: AppColors.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                isCorrect ? Icons.check_circle : Icons.cancel,
                color: statusColor,
                size: 18,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Tu respuesta: ${answer.selectedOptionLabel}',
                  style: styles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Correcta: ${answer.correctOptionLabel}',
            style: styles.bodyMedium.copyWith(
              color: statusColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
