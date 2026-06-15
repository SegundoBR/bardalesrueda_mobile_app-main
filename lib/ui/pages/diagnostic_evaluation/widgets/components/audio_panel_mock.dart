import 'package:flutter/material.dart';
import 'package:mobile_app/presentation/theme/theme.dart';

class AudioPanelMock extends StatelessWidget {
  const AudioPanelMock({
    super.key,
    required this.onReplayQuestion,
    required this.isSpeaking,
  });

  final VoidCallback onReplayQuestion;
  final bool isSpeaking;

  @override
  Widget build(BuildContext context) {
    final styles = context.styles;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _AudioControlIcon(isSpeaking: isSpeaking, onTap: onReplayQuestion),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                _AudioWaveLine(),
                const SizedBox(height: 18),
                Text(
                  isSpeaking ? 'Reproduciendo...' : 'Toca para repetir',
                  style: styles.diagnosticBody.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AudioControlIcon extends StatelessWidget {
  const _AudioControlIcon({required this.isSpeaking, required this.onTap});

  final bool isSpeaking;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Repetir pregunta',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: 44,
          height: 44,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: isSpeaking ? AppColors.successBrand : AppColors.primary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.volume_up_rounded,
              color: AppColors.white,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

class _AudioWaveLine extends StatelessWidget {
  const _AudioWaveLine();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: Row(
        children: List.generate(
          18,
          (index) => Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Container(
                height: 3 + ((index % 4) * 3),
                decoration: BoxDecoration(
                  color: AppColors.diagnosticTitle.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
