import 'package:flutter/material.dart';

import '../../presentation/theme/theme.dart';
import '../../presentation/widgets/base_card.dart';

class IconAppBar extends StatelessWidget {
  const IconAppBar({
    super.key,
    required this.icon,
    required this.onTap,
    this.count,
  });

  final IconData icon;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        BaseCard(
          width: 40,
          height: 40,
          isCircle: true,
          disableSplash: true,
          clipBehavior: Clip.antiAlias,
          onTap: onTap,
          child: Center(
            child: Icon(icon, color: AppColors.textSecondary, size: 20),
          ),
        ),

        // Badge
        if (count != null && count! > 0)
          Positioned(right: -4, top: -4, child: _Badge(count: count!)),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final text = count > 99 ? '99+' : count.toString();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(12),
      ),
      constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
