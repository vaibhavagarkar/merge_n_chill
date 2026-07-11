import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/game_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/customer_order.dart';
import '../../logic/merge_game/merge_game_bloc.dart';
import '../../logic/merge_game/merge_game_event.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    required this.order,
    required this.completedOrders,
    required this.canServe,
    super.key,
  });

  final CustomerOrder order;
  final int completedOrders;
  final bool canServe;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3D8),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFFFD47C), width: 1.5),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 14,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              color: Color(0xFFFFD98E),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                order.customerEmoji,
                style: const TextStyle(fontSize: 27),
              ),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  order.customerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.deepTea,
                    fontWeight: FontWeight.w900,
                    height: 1,
                  ),
                ),
                Text(
                  order.line,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.masalaBrown.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 5,
                  runSpacing: 5,
                  children: <Widget>[
                    for (final requirement in order.requirements)
                      _RequirementChip(requirement: requirement),
                    _RewardChip(rewardCoins: order.rewardCoins),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 9),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                '#${completedOrders + 1}',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.masalaBrown.withValues(alpha: 0.7),
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              _ServeButton(enabled: canServe),
            ],
          ),
        ],
      ),
    );
  }
}

class _RequirementChip extends StatelessWidget {
  const _RequirementChip({required this.requirement});

  final OrderRequirement requirement;

  @override
  Widget build(BuildContext context) {
    return _TinyChip(
      text:
          '${requirement.quantity}x ${GameConstants.emojiForLevel(requirement.level)}',
      backgroundColor: const Color(0xFFFFE7AE),
      textColor: AppTheme.masalaBrown,
    );
  }
}

class _RewardChip extends StatelessWidget {
  const _RewardChip({required this.rewardCoins});

  final int rewardCoins;

  @override
  Widget build(BuildContext context) {
    return _TinyChip(
      text: '+$rewardCoins 🪙',
      backgroundColor: const Color(0xFFFFC85B),
      textColor: AppTheme.deepTea,
    );
  }
}

class _TinyChip extends StatelessWidget {
  const _TinyChip({
    required this.text,
    required this.backgroundColor,
    required this.textColor,
  });

  final String text;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: textColor,
          fontWeight: FontWeight.w900,
          height: 1,
        ),
      ),
    );
  }
}

class _ServeButton extends StatefulWidget {
  const _ServeButton({required this.enabled});

  final bool enabled;

  @override
  State<_ServeButton> createState() => _ServeButtonState();
}

class _ServeButtonState extends State<_ServeButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scale = widget.enabled && _pressed ? 0.94 : 1.0;

    return GestureDetector(
      onTapDown: widget.enabled ? (_) => setState(() => _pressed = true) : null,
      onTapCancel: widget.enabled
          ? () => setState(() => _pressed = false)
          : null,
      onTapUp: widget.enabled ? (_) => setState(() => _pressed = false) : null,
      onTap: widget.enabled
          ? () => context.read<MergeGameBloc>().add(const ServeOrderEvent())
          : null,
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 90),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: widget.enabled
                ? const Color(0xFFB85A2B)
                : const Color(0xFFE2C38C),
            borderRadius: BorderRadius.circular(16),
            boxShadow: widget.enabled
                ? const <BoxShadow>[
                    BoxShadow(
                      color: Color(0x33000000),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Text(
            'Serve',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: widget.enabled ? Colors.white : const Color(0xFF8E6C43),
              fontWeight: FontWeight.w900,
              height: 1,
            ),
          ),
        ),
      ),
    );
  }
}
