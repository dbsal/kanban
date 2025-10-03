import 'package:flutter/material.dart';
import 'package:kanban/enums/kanban_status.dart';
import 'package:kanban/providers/kanban_provider.dart';
import 'package:kanban/theme/app_size.dart';
import 'package:provider/provider.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class StatusIsland extends StatelessWidget {
  final KanbanStatus status;

  const StatusIsland({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSize.StatusIslandHeight,
      child: Row(
        spacing: 10,
        children: [
          Icon(status.icon, size: 26),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: status.bubbleColor,
                borderRadius: BorderRadius.circular(
                  AppSize.StatusIslandHeight + 10,
                ),
              ),
            ),
          ),
          // Status 아이템 개수
          _buildCircleBubble(
            child: Text(
              '2',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
            ),
          ),
          // 추가하기
          _buildCircleBubble(
            onTap: () {
              debugPrint('$status 추가하기');
              context.read<KanbanProvider>().addItem(status, 'New Task');
            },
            visible: status == KanbanStatus.done,
            child: Icon(LucideIcons.plus, size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleBubble({
    bool visible = true,
    required Widget child,
    VoidCallback? onTap,
  }) {
    if (!visible) {
      return SizedBox.fromSize(
        size: Size.fromWidth(AppSize.StatusIslandHeight),
      );
    }
    return InkWell(
      onTap: onTap,
      child: Container(
        width: AppSize.StatusIslandHeight,
        height: AppSize.StatusIslandHeight,
        alignment: Alignment.center,
        decoration: visible
            ? BoxDecoration(color: status.bubbleColor, shape: BoxShape.circle)
            : null,
        child: child,
      ),
    );
  }
}
