import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/game_constants.dart';
import '../models/grid_slot.dart';

class SavedGame {
  const SavedGame({
    required this.grid,
    required this.coins,
    required this.activeOrderIndex,
    required this.completedOrders,
  });

  final List<GridSlot> grid;
  final int coins;
  final int activeOrderIndex;
  final int completedOrders;
}

class GameRepository {
  GameRepository({SharedPreferences? preferences}) : _preferences = preferences;

  static const String _saveKey = 'merge_n_chill_save_v1';

  final SharedPreferences? _preferences;

  Future<SavedGame> loadGame() async {
    final prefs = _preferences ?? await SharedPreferences.getInstance();
    final rawJson = prefs.getString(_saveKey);

    if (rawJson == null) {
      return SavedGame(
        grid: createEmptyGrid(),
        coins: GameConstants.startingCoins,
        activeOrderIndex: 0,
        completedOrders: 0,
      );
    }

    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final slotsJson = decoded['grid'] as List<dynamic>;

    return SavedGame(
      grid: slotsJson
          .map((slot) => GridSlot.fromJson(slot as Map<String, dynamic>))
          .toList(),
      coins: decoded['coins'] as int? ?? GameConstants.startingCoins,
      activeOrderIndex: decoded['activeOrderIndex'] as int? ?? 0,
      completedOrders: decoded['completedOrders'] as int? ?? 0,
    );
  }

  Future<void> saveGame({
    required List<GridSlot> grid,
    required int coins,
    required int activeOrderIndex,
    required int completedOrders,
  }) async {
    final prefs = _preferences ?? await SharedPreferences.getInstance();
    final encoded = jsonEncode(<String, dynamic>{
      'grid': grid.map((slot) => slot.toJson()).toList(),
      'coins': coins,
      'activeOrderIndex': activeOrderIndex,
      'completedOrders': completedOrders,
    });

    await prefs.setString(_saveKey, encoded);
  }

  List<GridSlot> createEmptyGrid() {
    return List<GridSlot>.generate(
      GameConstants.slotCount,
      (index) => GridSlot(index: index),
    );
  }
}
