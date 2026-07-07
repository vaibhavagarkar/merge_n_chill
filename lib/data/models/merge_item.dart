import 'package:equatable/equatable.dart';

class MergeItem extends Equatable {
  const MergeItem({
    required this.id,
    required this.itemType,
    required this.level,
  });

  final String id;
  final String itemType;
  final int level;

  factory MergeItem.fromJson(Map<String, dynamic> json) {
    return MergeItem(
      id: json['id'] as String,
      itemType: json['itemType'] as String,
      level: json['level'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'itemType': itemType, 'level': level};
  }

  @override
  List<Object?> get props => <Object?>[id, itemType, level];
}
