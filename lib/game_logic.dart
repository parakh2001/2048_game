import 'dart:math';

import 'package:assessment_2048/game_state.dart';

enum SwipeDirection { up, down, left, right }

// Pure Functional Game Logic
class GameLogic {
  static final Random _random = Random();

  static GameState initializeGame(int size) {
    final board = List.generate(size, (_) => List<int>.filled(size, 0));
    final stateWithTile1 = _addRandomTile(board);
    final stateWithTile2 = _addRandomTile(stateWithTile1);

    return GameState(
      board: stateWithTile2,
      score: 0,
      bestScore: 0,
      isGameOver: false,
      hasWon: false,
    );
  }

  static GameState makeMove(GameState state, SwipeDirection direction) {
    if (state.isGameOver) return state;

    final result = _processMove(state.board, direction);
    final newBoard = result['board'] as List<List<int>>;
    final scoreDelta = result['score'] as int;
    final moved = result['moved'] as bool;

    if (!moved) return state;

    final boardWithNewTile = _addRandomTile(newBoard);
    final newScore = state.score + scoreDelta;
    final hasWon = _checkWin(boardWithNewTile);
    final isGameOver = _checkGameOver(boardWithNewTile);

    return GameState(
      board: boardWithNewTile,
      score: newScore,
      bestScore: max(newScore, state.bestScore),
      isGameOver: isGameOver,
      hasWon: hasWon || state.hasWon,
    );
  }

  static Map<String, dynamic> _processMove(
    List<List<int>> board,
    SwipeDirection direction,
  ) {
    List<List<int>> rotatedBoard = _rotateBoard(board, direction);
    final result = _slideAndMerge(rotatedBoard);
    final processedBoard = result['board'] as List<List<int>>;
    final score = result['score'] as int;
    final moved = result['moved'] as bool;

    final finalBoard = _rotateBack(processedBoard, direction);

    return {'board': finalBoard, 'score': score, 'moved': moved};
  }

  static List<List<int>> _rotateBoard(
    List<List<int>> board,
    SwipeDirection direction,
  ) {
    switch (direction) {
      case SwipeDirection.left:
        return board.map((row) => List<int>.from(row)).toList();
      case SwipeDirection.right:
        return board.map((row) => row.reversed.toList()).toList();
      case SwipeDirection.up:
        return _transpose(board);
      case SwipeDirection.down:
        return _transpose(board).map((row) => row.reversed.toList()).toList();
    }
  }

  static List<List<int>> _rotateBack(
    List<List<int>> board,
    SwipeDirection direction,
  ) {
    switch (direction) {
      case SwipeDirection.left:
        return board;
      case SwipeDirection.right:
        return board.map((row) => row.reversed.toList()).toList();
      case SwipeDirection.up:
        return _transpose(board);
      case SwipeDirection.down:
        return _transpose(board.map((row) => row.reversed.toList()).toList());
    }
  }

  static List<List<int>> _transpose(List<List<int>> board) {
    final size = board.length;
    return List.generate(size, (i) => List.generate(size, (j) => board[j][i]));
  }

  static Map<String, dynamic> _slideAndMerge(List<List<int>> board) {
    int totalScore = 0;
    bool moved = false;
    final newBoard = <List<int>>[];

    for (var row in board) {
      final result = _processRow(row);
      newBoard.add(result['row'] as List<int>);
      totalScore += result['score'] as int;
      if (result['moved'] as bool) moved = true;
    }

    return {'board': newBoard, 'score': totalScore, 'moved': moved};
  }

  static Map<String, dynamic> _processRow(List<int> row) {
    final nonZero = row.where((val) => val != 0).toList();
    final merged = <int>[];
    int score = 0;
    int i = 0;

    while (i < nonZero.length) {
      if (i + 1 < nonZero.length && nonZero[i] == nonZero[i + 1]) {
        final mergedValue = nonZero[i] * 2;
        merged.add(mergedValue);
        score += mergedValue;
        i += 2;
      } else {
        merged.add(nonZero[i]);
        i++;
      }
    }

    while (merged.length < row.length) {
      merged.add(0);
    }

    final moved = !_listsEqual(row, merged);
    return {'row': merged, 'score': score, 'moved': moved};
  }

  static bool _listsEqual(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  static List<List<int>> _addRandomTile(List<List<int>> board) {
    final emptyPositions = <List<int>>[];
    for (int i = 0; i < board.length; i++) {
      for (int j = 0; j < board[i].length; j++) {
        if (board[i][j] == 0) {
          emptyPositions.add([i, j]);
        }
      }
    }

    if (emptyPositions.isEmpty) return board;

    final pos = emptyPositions[_random.nextInt(emptyPositions.length)];
    final value = _random.nextDouble() < 0.9 ? 2 : 4;

    final newBoard = board.map((row) => List<int>.from(row)).toList();
    newBoard[pos[0]][pos[1]] = value;

    return newBoard;
  }

  static bool _checkWin(List<List<int>> board) {
    for (var row in board) {
      if (row.contains(2048)) return true;
    }
    return false;
  }

  static bool _checkGameOver(List<List<int>> board) {
    // Check for empty cells
    for (var row in board) {
      if (row.contains(0)) return false;
    }

    // Check for possible merges horizontally
    for (var row in board) {
      for (int i = 0; i < row.length - 1; i++) {
        if (row[i] == row[i + 1]) return false;
      }
    }

    // Check for possible merges vertically
    for (int j = 0; j < board[0].length; j++) {
      for (int i = 0; i < board.length - 1; i++) {
        if (board[i][j] == board[i + 1][j]) return false;
      }
    }

    return true;
  }
}
