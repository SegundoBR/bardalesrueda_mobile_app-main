import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_app/presentation/theme/theme.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({
    super.key,
    this.title = '',
    this.subtitle = '',
    this.icon,
    this.iconColor,
    this.iconBackgroundColor,
    this.iconSize = 40,
    this.iconRadius = 50,
    this.titleStyle,
    this.subtitleStyle,
    this.spacing = 20,
    this.action,
  });

  final String title;
  final String subtitle;

  final Object? icon;

  final Color? iconColor;
  final Color? iconBackgroundColor;

  final double iconSize;
  final double iconRadius;
  final double spacing;

  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final styles = context.styles;

    return Center(
      child: Column(
        spacing: spacing,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) _buildIcon(),

          if (title.isNotEmpty || subtitle.isNotEmpty)
            Column(
              spacing: 10,
              children: [
                if (title.isNotEmpty) _buildTitle(styles),

                if (subtitle.isNotEmpty) _buildSubtitle(styles),
              ],
            ),

          if (action != null) action!,
        ],
      ),
    );
  }

  Widget _buildIcon() {
    return CircleAvatar(
      radius: iconRadius,
      backgroundColor: iconBackgroundColor ?? AppColors.surface,
      child: _resolveIcon(),
    );
  }

  Widget _resolveIcon() {
    if (icon is IconData) {
      return Icon(
        icon as IconData,
        size: iconSize,
        color: iconColor ?? AppColors.primary,
      );
    }

    if (icon is String) {
      final path = icon as String;

      if (path.toLowerCase().endsWith('.svg')) {
        return SvgPicture.asset(
          path,
          width: iconSize,
          height: iconSize,
          colorFilter: ColorFilter.mode(
            iconColor ?? AppColors.primary,
            BlendMode.srcIn,
          ),
        );
      }

      return Image.asset(
        path,
        width: iconSize,
        height: iconSize,
        fit: BoxFit.contain,
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildTitle(AppStyles styles) {
    return Text(
      title,
      textAlign: TextAlign.center,
      style: titleStyle ?? styles.title,
    );
  }

  Widget _buildSubtitle(AppStyles styles) {
    return Text(
      subtitle,
      textAlign: TextAlign.center,
      style:
          subtitleStyle ??
          styles.bodyMedium.copyWith(color: AppColors.textSecondary),
    );
  }
}
