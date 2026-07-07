import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/game_constants.dart';
import '../../data/models/grid_slot.dart';
import '../../data/models/merge_item.dart';
import '../../data/repositories/game_repository.dart';
import '../../utils/id_generator.dart';
import 'merge_game_event.dart';
import 'merge_game_state.dart';

class MergeGameBloc extends Bloc<MergeGameEvent, MergeGameState> {
  MergeGameBloc({required GameRepository repository})
    : _repository = repository,
      super(const GameLoading()) {
    on<LoadGameEvent>(_onLoadGame);
    on<SaveGameEvent>(_onSaveGame);
    on<SpawnItemEvent>(_onSpawnItem);
    on<MoveItemEvent>(_onMoveItem);
    on<MergeItemsEvent>(_onMergeItems);
  }

  final GameRepository _repository;

  Future<void> _onLoadGame(
    LoadGameEvent event,
    Emitter<MergeGameState> emit,
  ) async {
    emit(const GameLoading());

    try {
      final savedGame = await _repository.loadGame();
      emit(GameLoaded(grid: savedGame.grid, coins: savedGame.coins));
    } catch (_) {
      emit(const GameLoadFailure('Could not load your chai stall.'));
    }
  }

  Future<void> _onSaveGame(
    SaveGameEvent event,
    Emitter<MergeGameState> emit,
  ) async {
    final currentState = state;
    if (currentState is! GameLoaded) {
      return;
    }

    await _repository.saveGame(
      grid: currentState.grid,
      coins: currentState.coins,
    );
  }

  Future<void> _onSpawnItem(
    SpawnItemEvent event,
    Emitter<MergeGameState> emit,
  ) async {
    final currentState = state;
    if (currentState is! GameLoaded) {
      return;
    }

    final firstEmptyIndex = currentState.grid.indexWhere(
      (slot) => slot.item == null,
    );

    if (firstEmptyIndex == -1) {
      emit(GameBoardFull(grid: currentState.grid, coins: currentState.coins));
      return;
    }

    final updatedGrid = List<GridSlot>.from(currentState.grid);
    updatedGrid[firstEmptyIndex] = updatedGrid[firstEmptyIndex].copyWith(
      item: MergeItem(
        id: createItemId(),
        itemType: GameConstants.itemTypeForLevel(GameConstants.milkLevel),
        level: GameConstants.milkLevel,
      ),
    );

    await _persistAndEmit(
      emit,
      grid: updatedGrid,
      coins: currentState.coins,
      changedSlotIndex: firstEmptyIndex,
    );
  }

  Future<void> _onMoveItem(
    MoveItemEvent event,
    Emitter<MergeGameState> emit,
  ) async {
    final currentState = state;
    if (currentState is! GameLoaded ||
        event.fromIndex == event.toIndex ||
        !_isValidIndex(event.fromIndex) ||
        !_isValidIndex(event.toIndex)) {
      return;
    }

    final movingItem = currentState.grid[event.fromIndex].item;
    final targetItem = currentState.grid[event.toIndex].item;

    if (movingItem == null || targetItem != null) {
      return;
    }

    final updatedGrid = List<GridSlot>.from(currentState.grid);
    updatedGrid[event.fromIndex] = updatedGrid[event.fromIndex].copyWith(
      clearItem: true,
    );
    updatedGrid[event.toIndex] = updatedGrid[event.toIndex].copyWith(
      item: movingItem,
    );

    await _persistAndEmit(
      emit,
      grid: updatedGrid,
      coins: currentState.coins,
      changedSlotIndex: event.toIndex,
    );
  }

  Future<void> _onMergeItems(
    MergeItemsEvent event,
    Emitter<MergeGameState> emit,
  ) async {
    final currentState = state;
    if (currentState is! GameLoaded ||
        event.fromIndex == event.toIndex ||
        !_isValidIndex(event.fromIndex) ||
        !_isValidIndex(event.toIndex)) {
      return;
    }

    final sourceItem = currentState.grid[event.fromIndex].item;
    final targetItem = currentState.grid[event.toIndex].item;

    if (sourceItem == null ||
        targetItem == null ||
        sourceItem.itemType != targetItem.itemType ||
        sourceItem.level != targetItem.level ||
        !GameConstants.hasNextLevel(sourceItem.level)) {
      return;
    }

    final nextLevel = sourceItem.level + 1;
    final mergedItem = MergeItem(
      id: createItemId(),
      itemType: GameConstants.itemTypeForLevel(nextLevel),
      level: nextLevel,
    );

    final updatedGrid = List<GridSlot>.from(currentState.grid);
    updatedGrid[event.fromIndex] = updatedGrid[event.fromIndex].copyWith(
      clearItem: true,
    );
    updatedGrid[event.toIndex] = updatedGrid[event.toIndex].copyWith(
      item: mergedItem,
    );

    await _persistAndEmit(
      emit,
      grid: updatedGrid,
      coins: currentState.coins,
      changedSlotIndex: event.toIndex,
    );
  }

  Future<void> _persistAndEmit(
    Emitter<MergeGameState> emit, {
    required List<GridSlot> grid,
    required int coins,
    int? changedSlotIndex,
  }) async {
    await _repository.saveGame(grid: grid, coins: coins);
    emit(
      GameLoaded(grid: grid, coins: coins, changedSlotIndex: changedSlotIndex),
    );
  }

  bool _isValidIndex(int index) {
    return index >= 0 && index < GameConstants.slotCount;
  }
}
