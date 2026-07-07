import 'package:flutter/material.dart';

class GameConstants {
  const GameConstants._();

  static const int rowCount = 6;
  static const int columnCount = 7;
  static const int slotCount = rowCount * columnCount;
  static const int startingCoins = 0;
  static const int milkLevel = 1;

  static const List<String> mergeChain = <String>[
    'Milk',
    'Chai Cup',
    'Kettle',
    'Chai Stall',
    'Chai Franchise',
  ];

  static String itemTypeForLevel(int level) => mergeChain[level - 1];

  static bool hasNextLevel(int level) => level < mergeChain.length;

  static String emojiForLevel(int level) {
    return switch (level) {
      1 => '🥛',
      2 => '☕',
      3 => '🫖',
      4 => '🛖',
      _ => '🏪',
    };
  }

  static Color colorForLevel(int level) {
    return switch (level) {
      1 => const Color(0xFFFFF1D6),
      2 => const Color(0xFFFFD18B),
      3 => const Color(0xFFEAA14A),
      4 => const Color(0xFFC86632),
      _ => const Color(0xFF7B3F24),
    };
  }
}
