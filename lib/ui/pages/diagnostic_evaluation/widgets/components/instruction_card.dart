import 'package:flutter/material.dart';

import '../../../../../presentation/widgets/base_card.dart';

class InstructionCard extends StatelessWidget {
  const InstructionCard({super.key, required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return BaseCard(
      backgroundColor: Colors.white,
      padding: const EdgeInsets.all(14),
      shadowType: CardShadowType.low,
      child: Column(
        children: [
          // const Text(
          //   'Desliza tu dedo a la opcion corrrecta',
          //   textAlign: TextAlign.center,
          //   style: TextStyle(
          //     fontSize: 20,
          //     fontWeight: FontWeight.w800,
          //     color: Color(0xFF26242B),
          //     height: 1.15,
          //   ),
          // ),
          // const SizedBox(height: 8),
          // const Text(
          //   'El circulo central se mueve hacia el lado que elijas.',
          //   textAlign: TextAlign.center,
          //   style: TextStyle(
          //     fontSize: 14,
          //     fontWeight: FontWeight.w400,
          //     color: Color(0xFF6F7076),
          //     height: 1.2,
          //   ),
          // ),
          // const SizedBox(height: 14),
          _SwipeHintAnimation(animation: animation),
        ],
      ),
    );
  }
}

class _SwipeHintAnimation extends StatelessWidget {
  const _SwipeHintAnimation({required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        height: 50,
        child: AnimatedBuilder(
          animation: animation,
          builder: (context, _) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final trackWidth = constraints.maxWidth;
                const thumbSize = 50.0;
                final travel = (trackWidth - thumbSize).clamp(
                  0.0,
                  double.infinity,
                );

                return Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Center(
                      child: BaseCard(
                        backgroundColor: Colors.white,
                        shadowType: CardShadowType.low,
                        isCircle: true,
                      ),
                    ),
                    Positioned(
                      left: travel * animation.value,
                      child: Container(
                        width: thumbSize,
                        height: thumbSize,
                        decoration: BoxDecoration(
                          color: const Color(0xFFB94E50),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFB94E50,
                              ).withValues(alpha: 0.35),
                              blurRadius: 18,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.swipe_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
