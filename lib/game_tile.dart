import 'dart:math';

import 'package:assessment_2048/game_logic.dart';
import 'package:assessment_2048/game_overlay.dart';
import 'package:assessment_2048/game_state.dart';
import 'package:flutter/material.dart';

class GameBoard extends StatelessWidget {
  final GameState gameState;
  final Function(SwipeDirection) onSwipe;

  const GameBoard({Key? key, required this.gameState, required this.onSwipe})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = gameState.board.length;
    final screenWidth = MediaQuery.of(context).size.width;
    final maxBoardSize = min(screenWidth * 0.9, 500.0);
    final tileSize = (maxBoardSize - (size + 1) * 8) / size;

    return GestureDetector(
      onVerticalDragEnd: (details) {
        if (details.primaryVelocity! < -100) {
          onSwipe(SwipeDirection.up);
        } else if (details.primaryVelocity! > 100) {
          onSwipe(SwipeDirection.down);
        }
      },
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity! < -100) {
          onSwipe(SwipeDirection.left);
        } else if (details.primaryVelocity! > 100) {
          onSwipe(SwipeDirection.right);
        }
      },
      child: Container(
        width: maxBoardSize,
        height: maxBoardSize,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFBBADA0),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: List.generate(
            size,
            (i) => Expanded(
              child: Row(
                children: List.generate(
                  size,
                  (j) => Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: GameTile(
                        value: gameState.board[i][j],
                        size: tileSize,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
