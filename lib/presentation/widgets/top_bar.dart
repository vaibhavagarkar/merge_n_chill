import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class TopBar extends StatelessWidget {
  const TopBar({required this.coins, super.key});

  final int coins;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Merge & Chill',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppTheme.deepTea,
                  fontWeight: FontWeight.w900,
                  height: 0.95,
                ),
              ),
              Text(
                'Apni chai stall, one merge at a time',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.masalaBrown.withValues(alpha: 0.78),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF0C9),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFFFD887), width: 1.4),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x33000000),
                blurRadius: 12,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: <Widget>[
              const Text('🪙', style: TextStyle(fontSize: 20)),
              const SizedBox(width: 7),
              Text(
                '$coins',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppTheme.masalaBrown,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
