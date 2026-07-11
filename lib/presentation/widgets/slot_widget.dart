import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/grid_slot.dart';
import '../../logic/merge_game/merge_game_bloc.dart';
import '../../logic/merge_game/merge_game_event.dart';
import 'item_widget.dart';

class SlotWidget extends StatelessWidget {
  const SlotWidget({required this.slot, required this.animateItem, super.key});

  final GridSlot slot;
  final bool animateItem;

  @override
  Widget build(BuildContext context) {
    return DragTarget<int>(
      onWillAcceptWithDetails: (details) => details.data != slot.index,
      onAcceptWithDetails: (details) {
        final sourceIndex = details.data;
        final bloc = context.read<MergeGameBloc>();

        if (slot.item == null) {
          bloc.add(MoveItemEvent(fromIndex: sourceIndex, toIndex: slot.index));
        } else {
          bloc.add(
            MergeItemsEvent(fromIndex: sourceIndex, toIndex: slot.index),
          );
        }
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          decoration: BoxDecoration(
            color: isHovering
                ? const Color(0xFFFFE3A8)
                : const Color(0xFFFFF9E9),
            borderRadius: BorderRadius.circular(13),
            border: Border.all(
              color: isHovering
                  ? const Color(0xFFD46B32)
                  : const Color(0xFFEBC27C),
              width: isHovering ? 2.2 : 1.2,
            ),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x22000000),
                blurRadius: 7,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: slot.item == null
                ? const SizedBox.expand()
                : Draggable<int>(
                    data: slot.index,
                    feedback: Material(
                      color: Colors.transparent,
                      child: SizedBox(
                        width: 74,
                        height: 74,
                        child: ItemWidget(
                          item: slot.item!,
                          animate: false,
                          isDragging: true,
                        ),
                      ),
                    ),
                    childWhenDragging: Opacity(
                      opacity: 0.25,
                      child: ItemWidget(item: slot.item!, animate: false),
                    ),
                    child: ItemWidget(item: slot.item!, animate: animateItem),
                  ),
          ),
        );
      },
    );
  }
}
