import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/game_constants.dart';
import '../models/grid_slot.dart';

class SavedGame {
  const SavedGame({required this.grid, required this.coins});

  final List<GridSlot> grid;
  final int coins;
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
      );
    }

    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final slotsJson = decoded['grid'] as List<dynamic>;

    return SavedGame(
      grid: slotsJson
          .map((slot) => GridSlot.fromJson(slot as Map<String, dynamic>))
          .toList(),
      coins: decoded['coins'] as int? ?? GameConstants.startingCoins,
    );
  }

  Future<void> saveGame({
    required List<GridSlot> grid,
    required int coins,
  }) async {
    final prefs = _preferences ?? await SharedPreferences.getInstance();
    final encoded = jsonEncode(<String, dynamic>{
      'grid': grid.map((slot) => slot.toJson()).toList(),
      'coins': coins,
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
