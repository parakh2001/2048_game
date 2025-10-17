import 'package:flutter/material.dart';

class BoardSizeSelector extends StatelessWidget {
  final int currentSize;
  final Function(int) onSizeChanged;

  const BoardSizeSelector({
    Key? key,
    required this.currentSize,
    required this.onSizeChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Board Size: ', style: TextStyle(fontSize: 16)),
        ...List.generate(4, (index) {
          final size = index + 3;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              label: Text('${size}x$size'),
              selected: currentSize == size,
              onSelected: (selected) {
                if (selected) onSizeChanged(size);
              },
            ),
          );
        }),
      ],
    );
  }
}
