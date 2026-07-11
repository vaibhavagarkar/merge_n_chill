import 'package:equatable/equatable.dart';

abstract class MergeGameEvent extends Equatable {
  const MergeGameEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class LoadGameEvent extends MergeGameEvent {
  const LoadGameEvent();
}

class SaveGameEvent extends MergeGameEvent {
  const SaveGameEvent();
}

class SpawnItemEvent extends MergeGameEvent {
  const SpawnItemEvent();
}

class ServeOrderEvent extends MergeGameEvent {
  const ServeOrderEvent();
}

class MoveItemEvent extends MergeGameEvent {
  const MoveItemEvent({required this.fromIndex, required this.toIndex});

  final int fromIndex;
  final int toIndex;

  @override
  List<Object?> get props => <Object?>[fromIndex, toIndex];
}

class MergeItemsEvent extends MergeGameEvent {
  const MergeItemsEvent({required this.fromIndex, required this.toIndex});

  final int fromIndex;
  final int toIndex;

  @override
  List<Object?> get props => <Object?>[fromIndex, toIndex];
}
