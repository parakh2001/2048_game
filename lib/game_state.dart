class GameState {
  final List<List<int>> board;
  final int score;
  final int bestScore;
  final bool isGameOver;
  final bool hasWon;

  GameState({
    required this.board,
    required this.score,
    required this.bestScore,
    required this.isGameOver,
    required this.hasWon,
  });

  GameState copyWith({
    List<List<int>>? board,
    int? score,
    int? bestScore,
    bool? isGameOver,
    bool? hasWon,
  }) {
    return GameState(
      board: board ?? this.board.map((row) => List<int>.from(row)).toList(),
      score: score ?? this.score,
      bestScore: bestScore ?? this.bestScore,
      isGameOver: isGameOver ?? this.isGameOver,
      hasWon: hasWon ?? this.hasWon,
    );
  }
}
