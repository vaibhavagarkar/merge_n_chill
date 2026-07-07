import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_theme.dart';
import '../../data/repositories/game_repository.dart';
import '../../logic/merge_game/merge_game_bloc.dart';
import '../../logic/merge_game/merge_game_event.dart';
import '../../logic/merge_game/merge_game_state.dart';
import '../widgets/grid_widget.dart';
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

class _MergeBoardView extends StatelessWidget {
  const _MergeBoardView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<MergeGameBloc, MergeGameState>(
      listenWhen: (previous, current) => current is GameBoardFull,
      listener: (context, state) {
        final gameState = state as GameBoardFull;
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
        body: DecoratedBox(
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
          child: SafeArea(
            child: BlocBuilder<MergeGameBloc, MergeGameState>(
              builder: (context, state) {
                if (state is GameLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppTheme.masalaBrown,
                    ),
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
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
                  child: Column(
                    children: <Widget>[
                      TopBar(coins: gameState.coins),
                      const SizedBox(height: 18),
                      Expanded(
                        child: Center(
                          child: GridWidget(
                            grid: gameState.grid,
                            changedSlotIndex: gameState.changedSlotIndex,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      const _GetMilkButton(),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _GetMilkButton extends StatefulWidget {
  const _GetMilkButton();

  @override
  State<_GetMilkButton> createState() => _GetMilkButtonState();
}

class _GetMilkButtonState extends State<_GetMilkButton> {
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
          child: Text(
            'Get Milk',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}
