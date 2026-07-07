import 'package:equatable/equatable.dart';

import '../../data/models/grid_slot.dart';

abstract class MergeGameState extends Equatable {
  const MergeGameState();

  @override
  List<Object?> get props => <Object?>[];
}

class GameLoading extends MergeGameState {
  const GameLoading();
}

class GameLoaded extends MergeGameState {
  const GameLoaded({
    required this.grid,
    required this.coins,
    this.changedSlotIndex,
    this.message,
  });

  final List<GridSlot> grid;
  final int coins;
  final int? changedSlotIndex;
  final String? message;

  GameLoaded copyWith({
    List<GridSlot>? grid,
    int? coins,
    int? changedSlotIndex,
    String? message,
    bool clearChangedSlot = false,
    bool clearMessage = false,
  }) {
    return GameLoaded(
      grid: grid ?? this.grid,
      coins: coins ?? this.coins,
      changedSlotIndex: clearChangedSlot
          ? null
          : changedSlotIndex ?? this.changedSlotIndex,
      message: clearMessage ? null : message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[grid, coins, changedSlotIndex, message];
}

class GameBoardFull extends GameLoaded {
  const GameBoardFull({required super.grid, required super.coins})
    : super(message: 'Board full! Merge a few items to make room.');
}

class GameLoadFailure extends MergeGameState {
  const GameLoadFailure(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
