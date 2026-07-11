import 'package:flutter/material.dart';

import '../../core/constants/game_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/merge_item.dart';

class ItemWidget extends StatelessWidget {
  const ItemWidget({
    required this.item,
    required this.animate,
    this.isDragging = false,
    super.key,
  });

  final MergeItem item;
  final bool animate;
  final bool isDragging;

  @override
  Widget build(BuildContext context) {
    final baseColor = GameConstants.colorForLevel(item.level);
    final progressScale = (0.96 + (item.level * 0.018)).clamp(0.98, 1.12);

    return TweenAnimationBuilder<double>(
      key: ValueKey<String>(item.id),
      tween: Tween<double>(begin: animate ? 0.58 : 1, end: 1),
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value * (isDragging ? 1.06 : progressScale),
          child: child,
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            center: const Alignment(-0.35, -0.45),
            radius: 0.95,
            colors: <Color>[Colors.white.withValues(alpha: 0.92), baseColor],
          ),
          border: Border.all(
            color: item.level >= 4
                ? const Color(0xFFFFE189)
                : Colors.white.withValues(alpha: 0.85),
            width: item.level >= 4 ? 3 : 2,
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: const Color(
                0xFF7A351D,
              ).withValues(alpha: item.level >= 4 ? 0.42 : 0.24),
              blurRadius: item.level >= 4 ? 16 : 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  GameConstants.emojiForLevel(item.level),
                  style: const TextStyle(fontSize: 31),
                ),
                Text(
                  'L${item.level}',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppTheme.deepTea,
                    fontWeight: FontWeight.w900,
                    height: 0.75,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
