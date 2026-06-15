// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

enum CardShadowType { none, low, medium, high, ultra }

class BaseCard extends StatefulWidget {
  const BaseCard({
    super.key,
    this.width,
    this.height,
    this.onTap,
    this.backgroundColor,
    this.child,
    this.padding,
    this.margin,
    this.borderRadius = 12,
    this.border,
    this.shadowType = CardShadowType.none,
    this.radius,
    this.tooltip,
    this.boxShadow,
    this.gradient,
    this.isCircle = false,
    this.enablePressEffect = true,
    this.disableSplash = false,
    this.clipBehavior = Clip.none,
    this.animatedDuration = 200,
  });

  final double? width;
  final double? height;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Widget? child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double borderRadius;
  final Border? border;
  final CardShadowType shadowType;
  final BorderRadius? radius;
  final String? tooltip;
  final List<BoxShadow>? boxShadow;
  final Gradient? gradient;
  final bool isCircle;
  final bool enablePressEffect;
  final bool disableSplash; // 👈 NUEVO
  final Clip clipBehavior;
  final int animatedDuration;

  @override
  State<BaseCard> createState() => _BaseCardState();
}

class _BaseCardState extends State<BaseCard> {
  bool _pressed = false;

  bool get _isInteractive => widget.onTap != null;

  bool get _shouldAnimate => _isInteractive && widget.enablePressEffect;

  BorderRadius? get _radius => widget.isCircle
      ? null
      : (widget.radius ?? BorderRadius.circular(widget.borderRadius));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final shadows =
        widget.boxShadow ?? _shadowFromType(widget.shadowType, isDark);

    Widget card = AnimatedScale(
      scale: _pressed && _shouldAnimate ? 0.97 : 1,
      duration: Duration(milliseconds: 120),
      curve: Curves.easeOut,
      child: AnimatedContainer(
        duration: Duration(milliseconds: widget.animatedDuration),
        width: widget.width,
        height: widget.height,
        margin: widget.margin,
        clipBehavior: widget.clipBehavior,
        decoration: BoxDecoration(
          color: widget.gradient == null
              ? (widget.backgroundColor ??
                    (widget.shadowType != CardShadowType.none
                        ? theme.cardColor
                        : Colors.transparent))
              : null,
          gradient: widget.gradient,
          borderRadius: _radius,
          border: widget.border,
          boxShadow: shadows,
          shape: widget.isCircle ? BoxShape.circle : BoxShape.rectangle,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            onTapDown: _shouldAnimate
                ? (_) => setState(() => _pressed = true)
                : null,
            onTapUp: _shouldAnimate
                ? (_) => setState(() => _pressed = false)
                : null,
            onTapCancel: _shouldAnimate
                ? () => setState(() => _pressed = false)
                : null,
            borderRadius: _radius,
            hoverColor: !widget.disableSplash ? Colors.transparent : null,
            overlayColor: WidgetStatePropertyAll(
              !widget.disableSplash ? Colors.transparent : null,
            ),
            focusColor: !widget.disableSplash ? Colors.transparent : null,
            splashColor: !widget.disableSplash ? Colors.transparent : null,
            highlightColor: !widget.disableSplash ? Colors.transparent : null,
            child: Padding(
              padding: widget.padding ?? EdgeInsets.zero,
              child: widget.child,
            ),
          ),
        ),
      ),
    );

    if (widget.tooltip != null) {
      card = Tooltip(
        message: widget.tooltip!,
        waitDuration: const Duration(milliseconds: 400),
        child: card,
      );
    }

    return card;
  }

  List<BoxShadow> _shadowFromType(CardShadowType type, bool isDark) {
    switch (type) {
      case CardShadowType.low:
        return [
          BoxShadow(
            color: isDark
                ? AppColors.white.withValues(alpha: 0.03)
                : AppColors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ];
      case CardShadowType.medium:
        return [
          BoxShadow(
            color: isDark
                ? AppColors.white.withValues(alpha: 0.05)
                : AppColors.black.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ];
      case CardShadowType.high:
        return [
          BoxShadow(
            color: isDark
                ? AppColors.white.withValues(alpha: 0.08)
                : AppColors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ];
      case CardShadowType.ultra:
        return [
          BoxShadow(
            color: isDark
                ? AppColors.white.withValues(alpha: 0.10)
                : AppColors.black.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ];
      case CardShadowType.none:
        return const [];
    }
  }
}
