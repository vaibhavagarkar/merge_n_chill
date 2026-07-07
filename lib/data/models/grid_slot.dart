import 'package:equatable/equatable.dart';

import 'merge_item.dart';

class GridSlot extends Equatable {
  const GridSlot({required this.index, this.item});

  final int index;
  final MergeItem? item;

  GridSlot copyWith({MergeItem? item, bool clearItem = false}) {
    return GridSlot(index: index, item: clearItem ? null : item ?? this.item);
  }

  factory GridSlot.fromJson(Map<String, dynamic> json) {
    final itemJson = json['item'] as Map<String, dynamic>?;

    return GridSlot(
      index: json['index'] as int,
      item: itemJson == null ? null : MergeItem.fromJson(itemJson),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'index': index, 'item': item?.toJson()};
  }

  @override
  List<Object?> get props => <Object?>[index, item];
}
