import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/game_constants.dart';
import '../../data/models/customer_order.dart';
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
    on<ServeOrderEvent>(_onServeOrder);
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
      final activeOrderIndex = _normalizedOrderIndex(
        savedGame.activeOrderIndex,
      );
      emit(
        GameLoaded(
          grid: savedGame.grid,
          coins: savedGame.coins,
          activeOrder: GameConstants.customerOrders[activeOrderIndex],
          activeOrderIndex: activeOrderIndex,
          completedOrders: savedGame.completedOrders,
          canServeOrder: _canServeOrder(
            savedGame.grid,
            GameConstants.customerOrders[activeOrderIndex],
          ),
        ),
      );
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
      activeOrderIndex: currentState.activeOrderIndex,
      completedOrders: currentState.completedOrders,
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

    final emptySlotIndexes = currentState.grid
        .where((slot) => slot.item == null)
        .map((slot) => slot.index)
        .toList();

    if (emptySlotIndexes.isEmpty) {
      emit(
        GameBoardFull(
          grid: currentState.grid,
          coins: currentState.coins,
          activeOrder: currentState.activeOrder,
          activeOrderIndex: currentState.activeOrderIndex,
          completedOrders: currentState.completedOrders,
          canServeOrder: currentState.canServeOrder,
        ),
      );
      return;
    }

    final spawnIndex =
        emptySlotIndexes[Random().nextInt(emptySlotIndexes.length)];
    final updatedGrid = List<GridSlot>.from(currentState.grid);
    updatedGrid[spawnIndex] = updatedGrid[spawnIndex].copyWith(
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
      activeOrderIndex: currentState.activeOrderIndex,
      completedOrders: currentState.completedOrders,
      changedSlotIndex: spawnIndex,
    );
  }

  Future<void> _onServeOrder(
    ServeOrderEvent event,
    Emitter<MergeGameState> emit,
  ) async {
    final currentState = state;
    if (currentState is! GameLoaded ||
        !currentState.canServeOrder ||
        !_canServeOrder(currentState.grid, currentState.activeOrder)) {
      return;
    }

    final updatedGrid = List<GridSlot>.from(currentState.grid);

    for (final requirement in currentState.activeOrder.requirements) {
      var remaining = requirement.quantity;

      for (
        var index = 0;
        index < updatedGrid.length && remaining > 0;
        index++
      ) {
        if (updatedGrid[index].item?.level == requirement.level) {
          updatedGrid[index] = updatedGrid[index].copyWith(clearItem: true);
          remaining--;
        }
      }
    }

    final nextOrderIndex = _normalizedOrderIndex(
      currentState.activeOrderIndex + 1,
    );

    await _persistAndEmit(
      emit,
      grid: updatedGrid,
      coins: currentState.coins + currentState.activeOrder.rewardCoins,
      activeOrderIndex: nextOrderIndex,
      completedOrders: currentState.completedOrders + 1,
      message: 'Order served! +${currentState.activeOrder.rewardCoins} coins',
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
      activeOrderIndex: currentState.activeOrderIndex,
      completedOrders: currentState.completedOrders,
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
      activeOrderIndex: currentState.activeOrderIndex,
      completedOrders: currentState.completedOrders,
      changedSlotIndex: event.toIndex,
      message: nextLevel == GameConstants.mergeChain.length
          ? 'Global Chai Empire unlocked!'
          : null,
    );
  }

  Future<void> _persistAndEmit(
    Emitter<MergeGameState> emit, {
    required List<GridSlot> grid,
    required int coins,
    required int activeOrderIndex,
    required int completedOrders,
    int? changedSlotIndex,
    String? message,
  }) async {
    final normalizedOrderIndex = _normalizedOrderIndex(activeOrderIndex);
    final activeOrder = GameConstants.customerOrders[normalizedOrderIndex];

    await _repository.saveGame(
      grid: grid,
      coins: coins,
      activeOrderIndex: normalizedOrderIndex,
      completedOrders: completedOrders,
    );
    emit(
      GameLoaded(
        grid: grid,
        coins: coins,
        activeOrder: activeOrder,
        activeOrderIndex: normalizedOrderIndex,
        completedOrders: completedOrders,
        canServeOrder: _canServeOrder(grid, activeOrder),
        changedSlotIndex: changedSlotIndex,
        message: message,
      ),
    );
  }

  bool _isValidIndex(int index) {
    return index >= 0 && index < GameConstants.slotCount;
  }

  int _normalizedOrderIndex(int index) {
    return index % GameConstants.customerOrders.length;
  }

  bool _canServeOrder(List<GridSlot> grid, CustomerOrder activeOrder) {
    for (final requirement in activeOrder.requirements) {
      final matchingItemCount = grid
          .where((slot) => slot.item?.level == requirement.level)
          .length;

      if (matchingItemCount < requirement.quantity) {
        return false;
      }
    }

    return true;
  }
}
