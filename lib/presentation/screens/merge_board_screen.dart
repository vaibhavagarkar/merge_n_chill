import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_theme.dart';
import '../../data/repositories/game_repository.dart';
import '../../logic/merge_game/merge_game_bloc.dart';
import '../../logic/merge_game/merge_game_event.dart';
import '../../logic/merge_game/merge_game_state.dart';
import '../widgets/grid_widget.dart';
import '../widgets/order_card.dart';
import '../widgets/top_bar.dart';

class MergeBoardScreen extends StatelessWidget {
  const MergeBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MergeGameBloc>(
      create: (_) =>
          MergeGameBloc(repository: GameRepository())
            ..add(const LoadGameEvent()),
      child: const _MergeBoardView(),
    );
  }
}

class _MergeBoardView extends StatefulWidget {
  const _MergeBoardView();

  @override
  State<_MergeBoardView> createState() => _MergeBoardViewState();
}

class _MergeBoardViewState extends State<_MergeBoardView> {
  int _confettiBurst = 0;

  @override
  Widget build(BuildContext context) {
    return BlocListener<MergeGameBloc, MergeGameState>(
      listenWhen: (previous, current) =>
          current is GameLoaded && current.message != null,
      listener: (context, state) {
        final gameState = state as GameLoaded;

        if (_shouldCelebrate(gameState.message)) {
          setState(() => _confettiBurst++);
        }

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppTheme.deepTea,
              content: Text(gameState.message ?? 'Board full!'),
            ),
          );
      },
      child: Scaffold(
        body: Stack(
          children: <Widget>[
            const _BoardBackground(child: _BoardContent()),
            ConfettiBurstOverlay(burstKey: _confettiBurst),
          ],
        ),
      ),
    );
  }

  bool _shouldCelebrate(String? message) {
    return message != null &&
        (message.startsWith('Order served!') ||
            message == 'Global Chai Empire unlocked!');
  }
}

class _BoardBackground extends StatelessWidget {
  const _BoardBackground({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFFFFDFA2),
            Color(0xFFFFC069),
            Color(0xFFB8572F),
          ],
        ),
      ),
      child: SafeArea(child: child),
    );
  }
}

class _BoardContent extends StatelessWidget {
  const _BoardContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MergeGameBloc, MergeGameState>(
      builder: (context, state) {
        if (state is GameLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppTheme.masalaBrown),
          );
        }

        if (state is GameLoadFailure) {
          return Center(
            child: Text(
              state.message,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          );
        }

        final gameState = state as GameLoaded;

        return Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
          child: Column(
            children: <Widget>[
              TopBar(coins: gameState.coins),
              const SizedBox(height: 10),
              OrderCard(
                order: gameState.activeOrder,
                completedOrders: gameState.completedOrders,
                canServe: gameState.canServeOrder,
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Center(
                  child: GridWidget(
                    grid: gameState.grid,
                    changedSlotIndex: gameState.changedSlotIndex,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const _RestockStallButton(),
            ],
          ),
        );
      },
    );
  }
}

class ConfettiBurstOverlay extends StatefulWidget {
  const ConfettiBurstOverlay({required this.burstKey, super.key});

  final int burstKey;

  @override
  State<ConfettiBurstOverlay> createState() => _ConfettiBurstOverlayState();
}

class _ConfettiBurstOverlayState extends State<ConfettiBurstOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  @override
  void didUpdateWidget(covariant ConfettiBurstOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.burstKey != oldWidget.burstKey && widget.burstKey > 0) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: _ConfettiPainter(progress: _controller.value),
            );
          },
        ),
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({required this.progress});

  final double progress;

  static const List<Color> _colors = <Color>[
    Color(0xFFFFC24C),
    Color(0xFFFFF3D8),
    Color(0xFFE95F2C),
    Color(0xFF7B3F24),
    Color(0xFF48A868),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0) {
      return;
    }

    final eased = Curves.easeOutCubic.transform(progress);
    final opacity = (1 - progress).clamp(0.0, 1.0);
    final origin = Offset(size.width / 2, size.height * 0.28);

    for (var index = 0; index < 54; index++) {
      final angle = -3.0 + (index / 53) * 6.0;
      final distance = 42 + (index % 9) * 18.0;
      final fall = progress * progress * (90 + (index % 7) * 14);
      final drift = Offset(
        angle * distance * eased,
        -distance * 0.72 * eased + fall,
      );
      final position = origin + drift;
      final width = 5.0 + (index % 3) * 2;
      final height = 9.0 + (index % 4) * 2;
      final paint = Paint()
        ..color = _colors[index % _colors.length].withValues(alpha: opacity);

      canvas.save();
      canvas.translate(position.dx, position.dy);
      canvas.rotate((progress * 8) + index);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: width, height: height),
          const Radius.circular(2),
        ),
        paint,
      );
      canvas.restore();
    }

    final sparklePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = Colors.white.withValues(alpha: opacity * 0.85);

    for (var index = 0; index < 10; index++) {
      final x = origin.dx + ((index - 4.5) * 28 * eased);
      final y = origin.dy + 20 + ((index % 3) * 26 * eased);
      final radius = 5 + ((index % 4) * 2 * (1 - progress));
      canvas.drawCircle(Offset(x, y), radius.toDouble(), sparklePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _RestockStallButton extends StatefulWidget {
  const _RestockStallButton();

  @override
  State<_RestockStallButton> createState() => _RestockStallButtonState();
}

class _RestockStallButtonState extends State<_RestockStallButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) => setState(() => _pressed = false),
      onTap: () {
        context.read<MergeGameBloc>().add(const SpawnItemEvent());
      },
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1,
        duration: const Duration(milliseconds: 90),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: <Color>[Color(0xFFFFC24C), Color(0xFFEF7B34)],
            ),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x55000000),
                blurRadius: 16,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Text('🧺', style: TextStyle(fontSize: 23)),
              const SizedBox(width: 9),
              Text(
                'Restock Stall',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
