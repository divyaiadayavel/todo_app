import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../models/task.dart';
import '../providers/task_provider.dart';
import '../core/constants/colors.dart';
import '../screens/task_form_screen.dart';
import '../l10n/app_localizations.dart';

class TaskCard extends StatefulWidget {
  final Task task;
  final int index;

  const TaskCard({super.key, required this.task, required this.index});

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  bool isExpanded = false;

  IconData getCategoryIcon(Category category) {
    switch (category) {
      case Category.workout:
        return Icons.fitness_center;
      case Category.meeting:
        return Icons.work;
      case Category.shopping:
        return Icons.shopping_cart;
      case Category.work:
        return Icons.description;
      case Category.travel:
        return Icons.flight;
    }
  }

  Color getCategoryColor(Category category) {
    switch (category) {
      case Category.workout:
        return Colors.grey;
      case Category.meeting:
        return Colors.orange;
      case Category.shopping:
        return Colors.green;
      case Category.work:
        return Colors.purple;
      case Category.travel:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TaskProvider>();
    final task = widget.task;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    Color priorityColor = task.priority == Priority.high
        ? AppColors.high
        : task.priority == Priority.medium
            ? AppColors.medium
            : AppColors.low;

    return Dismissible(
      key: Key(task.hashCode.toString()),
      direction: DismissDirection.startToEnd,
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.only(left: 20),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (_) async {
        bool isUndoPressed = false;
        final messenger = ScaffoldMessenger.of(context);

        messenger.showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 5),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            content: Text(l10n.taskDeleted),
            action: SnackBarAction(
              label: l10n.undo,
              onPressed: () {
                isUndoPressed = true;
                messenger.hideCurrentSnackBar();
              },
            ),
          ),
        );

        await Future.delayed(const Duration(seconds: 1));

        if (isUndoPressed) return false;

        messenger.hideCurrentSnackBar();
        provider.deleteTask(widget.index);
        return true;
      },
      child: GestureDetector(
        onTap: () {
          setState(() => isExpanded = !isExpanded);
        },
        child: Card(
          color: theme.cardColor,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      height: 36,
                      width: 36,
                      decoration: BoxDecoration(
                        color: getCategoryColor(task.category),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        getCategoryIcon(task.category),
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 10),

                    /// ✅ TITLE + DESCRIPTION (NORMAL TEXT)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task.title,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: theme.textTheme.bodyLarge?.color,
                              decoration: task.isDone
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            task.description,
                            style: TextStyle(
                              color: theme.textTheme.bodyMedium?.color
                                  ?.withOpacity(0.6),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: priorityColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "${DateFormat("MMM dd").format(task.date)} • ${task.priority.name.toUpperCase()}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (isExpanded) ...[
                          const SizedBox(height: 6),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(Icons.edit,
                                    color: theme.colorScheme.primary),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => TaskFormScreen(
                                        task: task,
                                        index: widget.index,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                                icon: Icon(Icons.delete,
                                    color: theme.colorScheme.primary),
                                onPressed: () {
                                  provider.deleteTask(widget.index);
                                },
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
                if (isExpanded) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Checkbox(
                        value: task.isDone,
                        activeColor: theme.colorScheme.primary,
                        onChanged: (_) => provider.toggleTask(widget.index),
                      ),
                      Text(
                        l10n.markAsDone,
                        style: TextStyle(
                          color: theme.textTheme.bodyMedium?.color,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ).animate().scale(duration: 200.ms),
      ),
    );
  }
}
