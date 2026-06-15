import 'package:flutter/material.dart';
import 'package:mobile_app/presentation/widgets/base_card.dart';

import '../../../../../presentation/theme/theme.dart';

class QuestionHeroCard extends StatelessWidget {
  const QuestionHeroCard({
    super.key,
    required this.progress,
    required this.questionIndex,
    required this.totalQuestions,
    required this.question,
    required this.leftOption,
    required this.rightOption,
  });

  final double progress;
  final int questionIndex;
  final int totalQuestions;
  final String question;
  final String leftOption;
  final String rightOption;

  @override
  Widget build(BuildContext context) {
    return BaseCard(
      backgroundColor: Colors.white,
      padding: const EdgeInsets.all(14),
      shadowType: CardShadowType.low,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _RoundedBadge(
                label: 'Pregunta $questionIndex',
                color: const Color(0xFF2A2930),
                textColor: Colors.white,
              ),
              const Spacer(),
              _RoundedBadge(
                label: '$questionIndex de $totalQuestions',
                color: const Color(0xFFFFEEE9),
                textColor: const Color(0xFFB94E50),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: const Color(0xFFE7E2E1),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFFB94E50),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Center(
            child: Text(
              question,
              style: AppStyles(context).bodyLarge,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _OptionPreviewCard(
                  title: 'Izquierda',
                  value: leftOption,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _OptionPreviewCard(title: 'Derecha', value: rightOption),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundedBadge extends StatelessWidget {
  const _RoundedBadge({
    required this.label,
    required this.color,
    required this.textColor,
  });

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _OptionPreviewCard extends StatelessWidget {
  const _OptionPreviewCard({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return BaseCard(
      backgroundColor: Colors.white,
      padding: const EdgeInsets.all(14),
      shadowType: CardShadowType.low,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Color(0xFF7A7B80),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Color(0xFF2A2930),
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
