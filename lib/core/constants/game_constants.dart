import 'package:flutter/material.dart';

import '../../data/models/customer_order.dart';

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
    'City Chai Chain',
    'Desi Tea Brand',
    'Premium Tea Lounge',
    'India Chai Brand',
    'Global Chai Empire',
  ];

  static const List<CustomerOrder> customerOrders = <CustomerOrder>[
    CustomerOrder(
      customerName: 'College Student',
      customerEmoji: '🎒',
      line: 'Needs chai before class',
      requirements: <OrderRequirement>[OrderRequirement(level: 2, quantity: 1)],
      rewardCoins: 12,
    ),
    CustomerOrder(
      customerName: 'Auto Driver',
      customerEmoji: '🛺',
      line: 'Quick roadside cutting',
      requirements: <OrderRequirement>[OrderRequirement(level: 2, quantity: 2)],
      rewardCoins: 28,
    ),
    CustomerOrder(
      customerName: 'Office Worker',
      customerEmoji: '💼',
      line: 'Team chai break',
      requirements: <OrderRequirement>[OrderRequirement(level: 3, quantity: 1)],
      rewardCoins: 45,
    ),
    CustomerOrder(
      customerName: 'Wedding Caterer',
      customerEmoji: '🎉',
      line: 'Bulk chai prep',
      requirements: <OrderRequirement>[OrderRequirement(level: 3, quantity: 2)],
      rewardCoins: 110,
    ),
    CustomerOrder(
      customerName: 'Influencer',
      customerEmoji: '📸',
      line: 'Wants a viral chai spot',
      requirements: <OrderRequirement>[OrderRequirement(level: 4, quantity: 1)],
      rewardCoins: 160,
    ),
    CustomerOrder(
      customerName: 'Tourist Group',
      customerEmoji: '🧳',
      line: 'Authentic chai experience',
      requirements: <OrderRequirement>[OrderRequirement(level: 5, quantity: 1)],
      rewardCoins: 320,
    ),
    CustomerOrder(
      customerName: 'Mall Manager',
      customerEmoji: '🏬',
      line: 'Wants a city-wide chai counter',
      requirements: <OrderRequirement>[OrderRequirement(level: 6, quantity: 1)],
      rewardCoins: 620,
    ),
    CustomerOrder(
      customerName: 'Tea Distributor',
      customerEmoji: '📦',
      line: 'Needs a branded chai supply',
      requirements: <OrderRequirement>[OrderRequirement(level: 7, quantity: 1)],
      rewardCoins: 1200,
    ),
    CustomerOrder(
      customerName: 'Luxury Cafe Owner',
      customerEmoji: '✨',
      line: 'Looking for premium masala chai',
      requirements: <OrderRequirement>[OrderRequirement(level: 8, quantity: 1)],
      rewardCoins: 2400,
    ),
    CustomerOrder(
      customerName: 'Airport Vendor',
      customerEmoji: '✈️',
      line: 'Chai for travelers across India',
      requirements: <OrderRequirement>[OrderRequirement(level: 9, quantity: 1)],
      rewardCoins: 5000,
    ),
    CustomerOrder(
      customerName: 'Global Investor',
      customerEmoji: '🌍',
      line: 'Ready to take chai worldwide',
      requirements: <OrderRequirement>[
        OrderRequirement(level: 10, quantity: 1),
      ],
      rewardCoins: 12000,
    ),
  ];

  static String itemTypeForLevel(int level) => mergeChain[level - 1];

  static bool hasNextLevel(int level) => level < mergeChain.length;

  static String emojiForLevel(int level) {
    return switch (level) {
      1 => '🥛',
      2 => '☕',
      3 => '🫖',
      4 => '🛖',
      5 => '🏪',
      6 => '🏬',
      7 => '📦',
      8 => '✨',
      9 => '🇮🇳',
      _ => '🌍',
    };
  }

  static Color colorForLevel(int level) {
    return switch (level) {
      1 => const Color(0xFFFFF1D6),
      2 => const Color(0xFFFFD18B),
      3 => const Color(0xFFEAA14A),
      4 => const Color(0xFFC86632),
      5 => const Color(0xFF7B3F24),
      6 => const Color(0xFF9B3E5E),
      7 => const Color(0xFF5E4AA8),
      8 => const Color(0xFF2F7E73),
      9 => const Color(0xFF265C9E),
      _ => const Color(0xFF20124D),
    };
  }
}
