import 'package:flutter/material.dart';
import 'package:mobile_app/presentation/theme/theme.dart';
import 'package:mobile_app/presentation/widgets/base_card.dart';

class AnswerRow extends StatelessWidget {
  const AnswerRow({
    super.key,
    required this.leftLabel,
    required this.rightLabel,
    required this.selected,
    required this.onAnswerSelected,
  });

  final String leftLabel;
  final String rightLabel;
  final String? selected;
  final ValueChanged<String> onAnswerSelected;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final isNarrow = availableWidth < 360;
        final sideWidth = (availableWidth * 0.28).clamp(
          80.0,
          isNarrow ? 100.0 : 116.0,
        );
        final sideHeight = (sideWidth * 1.35).clamp(100.0, 148.0);
        final centerSize = (availableWidth * 0.33).clamp(
          112.0,
          isNarrow ? 138.0 : 152.0,
        );
        final horizontalSpacing = isNarrow ? 6.0 : 8.0;

        return Row(
          children: [
            _ChoiceBox(
              label: leftLabel,
              selected: selected == 'left',
              width: sideWidth,
              height: sideHeight,
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalSpacing),
                child: _DraggableCenterButton(
                  size: centerSize,
                  selected: selected,
                  onAnswerSelected: onAnswerSelected,
                ),
              ),
            ),
            _ChoiceBox(
              label: rightLabel,
              selected: selected == 'right',
              width: sideWidth,
              height: sideHeight,
            ),
          ],
        );
      },
    );
  }
}

class _ChoiceBox extends StatelessWidget {
  const _ChoiceBox({
    required this.label,
    required this.selected,
    required this.width,
    required this.height,
  });

  final String label;
  final bool selected;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      label: 'Opcion $label',
      child: SizedBox(
        width: width,
        height: height,
        child: BaseCard(
          backgroundColor: selected ? AppColors.primaryLight : Colors.white,
          borderRadius: width * 0.26,
          shadowType: CardShadowType.low,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Center(
              child: Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: AppStyles(context).bodyMedium.copyWith(
                  color: const Color(0xFF3A3A41),
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.2,
                  height: 1.2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DraggableCenterButton extends StatefulWidget {
  const _DraggableCenterButton({
    required this.size,
    required this.selected,
    required this.onAnswerSelected,
  });

  final double size;
  final String? selected;
  final ValueChanged<String> onAnswerSelected;

  @override
  State<_DraggableCenterButton> createState() => _DraggableCenterButtonState();
}

class _DraggableCenterButtonState extends State<_DraggableCenterButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Animation<double>? _positionAnimation;
  double _position = 0.5;
  bool _dragging = false;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 220),
        )..addListener(() {
          final animation = _positionAnimation;
          if (animation != null && mounted) {
            setState(() {
              _position = animation.value;
            });
          }
        });
  }

  @override
  void didUpdateWidget(covariant _DraggableCenterButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected != oldWidget.selected && widget.selected != null) {
      _animateTo(widget.selected == 'left' ? 0.0 : 1.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _animateTo(double target) {
    _positionAnimation = Tween<double>(
      begin: _position,
      end: target,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller
      ..reset()
      ..forward();
  }

  void _commitSelection() {
    final selection = _position < 0.5 ? 'left' : 'right';
    _animateTo(selection == 'left' ? 0.0 : 1.0);
    widget.onAnswerSelected(selection);
  }

  @override
  Widget build(BuildContext context) {
    final isCompact = widget.size < 130;
    final iconSize = (widget.size * 0.16).clamp(18.0, 24.0);
    final dragTextSize = (widget.size * 0.09).clamp(10.0, 13.0);
    final bottomLabelSize = isCompact ? 10.0 : 12.0;

    return SizedBox(
      height: widget.size + (isCompact ? 24 : 28),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final trackWidth = constraints.maxWidth;
          final thumbSize = widget.size;
          final travelWidth = (trackWidth - thumbSize).clamp(
            0.0,
            double.infinity,
          );
          final thumbLeft = travelWidth * _position;

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragStart: (_) {
              _controller.stop();
              setState(() => _dragging = true);
            },
            onHorizontalDragUpdate: (details) {
              if (travelWidth <= 0) return;
              setState(() {
                _position = (_position + (details.delta.dx / travelWidth))
                    .clamp(0.0, 1.0);
              });
            },
            onHorizontalDragEnd: (_) {
              setState(() => _dragging = false);
              _commitSelection();
            },
            onHorizontalDragCancel: () {
              setState(() => _dragging = false);
              _animateTo(_position < 0.5 ? 0.0 : 1.0);
            },
            child: Column(
              children: [
                SizedBox(height: isCompact ? 8 : 10),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fill(
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.horizontal(
                                      left: Radius.circular(999),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(999),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          left: thumbLeft,
                          top: 0,
                          bottom: 0,
                          child: AnimatedScale(
                            duration: const Duration(milliseconds: 120),
                            scale: _dragging ? 1.03 : 1.0,
                            child: Semantics(
                              button: true,
                              label: 'Deslizador para elegir respuesta',
                              child: BaseCard(
                                width: thumbSize,
                                height: thumbSize,
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFFDA5962),
                                    Color(0xFFB43C48),
                                  ],
                                ),
                                padding: const EdgeInsets.all(14),
                                shadowType: CardShadowType.low,
                                isCircle: true,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.swipe_rounded,
                                      color: Colors.white,
                                      size: iconSize,
                                    ),
                                    SizedBox(height: isCompact ? 2 : 4),
                                    Text(
                                      'DESLICE',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: dragTextSize,
                                        fontWeight: FontWeight.w800,
                                        height: 1.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: isCompact ? 6 : 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Izquierda',
                      style: TextStyle(
                        color: const Color(0xFF6F7076).withValues(alpha: 0.72),
                        fontSize: bottomLabelSize,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Derecha',
                      style: TextStyle(
                        color: const Color(0xFF6F7076).withValues(alpha: 0.72),
                        fontSize: bottomLabelSize,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
