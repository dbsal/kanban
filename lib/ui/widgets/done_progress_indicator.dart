import 'package:flutter/material.dart';
import 'package:kanban/providers/kanban_provider.dart';
import 'package:provider/provider.dart';

class DoneProgressIndicator extends StatelessWidget {
  const DoneProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<KanbanProvider>(
      builder: (_, provider, child) {
        final todoCount = 3;
        final doneCount = 0;

        return Row(
          spacing: 10,
          mainAxisSize: .min,
          children: [
            CircularProgressIndicator(
              value: doneCount / todoCount,
              color: Colors.lightBlue,
              backgroundColor: Colors.grey,
              strokeWidth: 8,
            ),
            Text('$doneCount/$todoCount 완료', style: TextStyle(fontSize: 20)),
          ],
        );
      },
    );
  }
}
