import 'package:flutter/material.dart';

import '../../presentation/theme/theme.dart';
import '../../presentation/widgets/base_card.dart';
import 'icon_app_bar.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  final IconData? icon;
  final VoidCallback? onTap;
  final Widget? childLeft;
  final Widget? secondary;
  final Widget? child;
  final String subtitle;
  final bool isBack;
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final bool isBackground;
  final TextStyle? titleStyle;

  const CustomAppBar({
    super.key,
    required this.title,
    this.icon,
    this.onTap,
    this.secondary,
    this.childLeft,
    this.child,
    this.subtitle = '',
    this.isBack = true,
    this.padding,
    this.backgroundColor,
    this.isBackground = true,
    this.titleStyle,
  });

  @override
  Widget build(BuildContext context) {
    final appBar = Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                spacing: 5,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: titleStyle ?? AppStyles(context).appBar,
                  ),

                  if (subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyles(context).bodySmall,
                    ),
                ],
              ),
            ),

            Row(
              spacing: 5,
              children: [
                if (secondary != null) secondary!,

                if (icon == null && isBack)
                  IconAppBar(
                    icon: Icons.close_rounded,
                    onTap: () => Navigator.pop(context),
                  ),
              ],
            ),
          ],
        ),

        if (child != null) child!,
      ],
    );

    if (isBackground) {
      return BaseCard(
        backgroundColor: backgroundColor ?? AppColors.card2,
        padding: padding ?? EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        shadowType: CardShadowType.low,
        radius: BorderRadius.vertical(bottom: Radius.circular(16)),
        child: appBar,
      );
    }

    return appBar;
  }
}
