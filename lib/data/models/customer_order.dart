import 'package:equatable/equatable.dart';

class OrderRequirement extends Equatable {
  const OrderRequirement({required this.level, required this.quantity});

  final int level;
  final int quantity;

  factory OrderRequirement.fromJson(Map<String, dynamic> json) {
    return OrderRequirement(
      level: json['level'] as int,
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'level': level, 'quantity': quantity};
  }

  @override
  List<Object?> get props => <Object?>[level, quantity];
}

class CustomerOrder extends Equatable {
  const CustomerOrder({
    required this.customerName,
    required this.customerEmoji,
    required this.line,
    required this.requirements,
    required this.rewardCoins,
  });

  final String customerName;
  final String customerEmoji;
  final String line;
  final List<OrderRequirement> requirements;
  final int rewardCoins;

  @override
  List<Object?> get props => <Object?>[
    customerName,
    customerEmoji,
    line,
    requirements,
    rewardCoins,
  ];
}
