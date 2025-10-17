import 'package:flutter/material.dart';

// UI Components
class ScoreBoard extends StatelessWidget {
  final int score;
  final int bestScore;

  const ScoreBoard({Key? key, required this.score, required this.bestScore})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ScoreCard(label: 'SCORE', value: score),
        const SizedBox(width: 10),
        _ScoreCard(label: 'BEST', value: bestScore),
      ],
    );
  }
}

class _ScoreCard extends StatelessWidget {
  final String label;
  final int value;

  const _ScoreCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFBBADA0),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFFEEE4DA),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            value.toString(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
