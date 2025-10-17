import 'package:assessment_2048/board_size_selector.dart';
import 'package:assessment_2048/game_logic.dart';
import 'package:assessment_2048/game_overlay.dart';
import 'package:assessment_2048/game_state.dart';
import 'package:assessment_2048/game_tile.dart';
import 'package:assessment_2048/main.dart';
import 'package:assessment_2048/scoreboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late GameState _gameState;
  int _boardSize = 4;

  @override
  void initState() {
    super.initState();
    _gameState = GameLogic.initializeGame(_boardSize);
  }

  void _handleSwipe(SwipeDirection direction) {
    setState(() {
      _gameState = GameLogic.makeMove(_gameState, direction);
    });
  }

  void _restartGame() {
    setState(() {
      _gameState = GameLogic.initializeGame(_boardSize);
    });
  }

  void _changeBoardSize(int newSize) {
    setState(() {
      _boardSize = newSize;
      _gameState = GameLogic.initializeGame(_boardSize);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('2048 Game'),
        centerTitle: true,
        elevation: 0,
      ),
      body: KeyboardListener(
        focusNode: FocusNode()..requestFocus(),
        autofocus: true,
        onKeyEvent: (event) {
          if (event is KeyDownEvent) {
            SwipeDirection? direction;
            if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
              direction = SwipeDirection.up;
            } else if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
              direction = SwipeDirection.down;
            } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
              direction = SwipeDirection.left;
            } else if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
              direction = SwipeDirection.right;
            }
            if (direction != null) {
              _handleSwipe(direction);
            }
          }
        },
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScoreBoard(
                  score: _gameState.score,
                  bestScore: _gameState.bestScore,
                ),
                const SizedBox(height: 20),
                BoardSizeSelector(
                  currentSize: _boardSize,
                  onSizeChanged: _changeBoardSize,
                ),
                const SizedBox(height: 20),
                GameBoard(gameState: _gameState, onSwipe: _handleSwipe),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _restartGame,
                      icon: const Icon(Icons.refresh),
                      label: const Text('New Game'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Use arrow keys or swipe to play',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ),
                if (_gameState.isGameOver || _gameState.hasWon)
                  GameOverlay(
                    hasWon: _gameState.hasWon,
                    isGameOver: _gameState.isGameOver,
                    onRestart: _restartGame,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
