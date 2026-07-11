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
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;
        final maxHeight = constraints.maxHeight;
        final boardWidth =
            (maxHeight * GameConstants.columnCount / GameConstants.rowCount)
                .clamp(0.0, maxWidth);

        return SizedBox(
          width: boardWidth,
          child: AspectRatio(
            aspectRatio: GameConstants.columnCount / GameConstants.rowCount,
            child: Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: const Color(0xEFFFF1D1),
                borderRadius: BorderRadius.circular(24),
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
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 4,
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
          ),
        );
      },
    );
  }
}
