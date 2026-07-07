import 'package:flutter/material.dart';

import '../../core/constants/game_constants.dart';
import '../../data/models/grid_slot.dart';
import 'slot_widget.dart';

class GridWidget extends StatelessWidget {
  const GridWidget({required this.grid, this.changedSlotIndex, super.key});

  final List<GridSlot> grid;
  final int? changedSlotIndex;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: GameConstants.columnCount / GameConstants.rowCount,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xEFFFF1D1),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: const Color(0xFFFFD98E), width: 2),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x44000000),
              blurRadius: 24,
              offset: Offset(0, 12),
            ),
          ],
        ),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: grid.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: GameConstants.columnCount,
            mainAxisSpacing: 7,
            crossAxisSpacing: 7,
          ),
          itemBuilder: (context, index) {
            final slot = grid[index];

            return SlotWidget(
              slot: slot,
              animateItem: changedSlotIndex == slot.index,
            );
          },
        ),
      ),
    );
  }
}
