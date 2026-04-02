import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../models/task.dart';
import '../providers/task_provider.dart';
import '../l10n/app_localizations.dart';
import '../core/constants/spacing.dart'; // ✅ ADD THIS

class TaskFormScreen extends StatefulWidget {
  final Task? task;
  final int? index;

  const TaskFormScreen({super.key, this.task, this.index});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final titleController = TextEditingController();
  final descController = TextEditingController();

  Priority priority = Priority.low;
  Category category = Category.workout;

  DateTime? selectedDate;

  @override
  void initState() {
    super.initState();

    if (widget.task != null) {
      titleController.text = widget.task!.title;
      descController.text = widget.task!.description;
      priority = widget.task!.priority;
      selectedDate = widget.task!.date;
      category = widget.task!.category;
    }
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  Widget buildInputBox({
    required Widget child,
    required ThemeData theme,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      height: 60,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.task != null;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: BackButton(
          color: theme.colorScheme.primary,
        ),
        centerTitle: true,
        title: Text(
          isEdit ? l10n.editTask : l10n.addTask,
          style: theme.textTheme.headlineMedium, // ✅ FIXED
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding, // ✅ FIXED
          child: Column(
            children: [
              // 📝 TITLE
              buildInputBox(
                theme: theme,
                child: Row(
                  children: [
                    Icon(Icons.task, color: theme.colorScheme.primary),
                    AppSpacing.wMedium,
                    Expanded(
                      child: TextField(
                        controller: titleController,
                        style: theme.textTheme.bodyMedium,
                        decoration: InputDecoration(
                          hintText: l10n.taskTitle,
                          hintStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.textTheme.bodyMedium?.color
                                ?.withOpacity(0.5),
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              AppSpacing.hMedium,

              // 📝 DESCRIPTION
              buildInputBox(
                theme: theme,
                child: Row(
                  children: [
                    Icon(Icons.notes, color: theme.colorScheme.primary),
                    AppSpacing.wMedium,
                    Expanded(
                      child: TextField(
                        controller: descController,
                        style: theme.textTheme.bodyMedium,
                        decoration: InputDecoration(
                          hintText: l10n.description,
                          hintStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.textTheme.bodyMedium?.color
                                ?.withOpacity(0.5),
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              AppSpacing.hMedium,

              // 📅 DATE
              InkWell(
                onTap: pickDate,
                child: buildInputBox(
                  theme: theme,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.calendar_today,
                              color: theme.colorScheme.primary),
                          AppSpacing.wMedium,
                          Text(
                            selectedDate == null
                                ? l10n.dueDate
                                : DateFormat("MMM dd, yyyy")
                                    .format(selectedDate!),
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                      Text(
                        l10n.pickDate,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              AppSpacing.hMedium,

              // 🚩 PRIORITY
              buildInputBox(
                theme: theme,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.flag, color: theme.colorScheme.primary),
                        AppSpacing.wMedium,
                        Text(
                          l10n.priority,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    DropdownButton<Priority>(
                      value: priority,
                      underline: const SizedBox(),
                      dropdownColor: theme.cardColor,
                      items: Priority.values.map((p) {
                        return DropdownMenuItem(
                          value: p,
                          child: Text(
                            p.name.toUpperCase(),
                            style: theme.textTheme.bodyMedium,
                          ),
                        );
                      }).toList(),
                      onChanged: (val) => setState(() => priority = val!),
                    ),
                  ],
                ),
              ),

              AppSpacing.hMedium,

              // 📂 CATEGORY
              buildInputBox(
                theme: theme,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.category, color: theme.colorScheme.primary),
                        AppSpacing.wMedium,
                        Text(
                          l10n.category,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    DropdownButton<Category>(
                      value: category,
                      underline: const SizedBox(),
                      dropdownColor: theme.cardColor,
                      items: Category.values.map((c) {
                        return DropdownMenuItem(
                          value: c,
                          child: Text(
                            c.name.toUpperCase(),
                            style: theme.textTheme.bodyMedium,
                          ),
                        );
                      }).toList(),
                      onChanged: (val) => setState(() => category = val!),
                    ),
                  ],
                ),
              ),

              AppSpacing.hLarge,

              // 🚀 BUTTON
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (titleController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.titleRequired)),
                    );
                    return;
                  }

                  final newTask = Task(
                    title: titleController.text,
                    description: descController.text,
                    date: selectedDate ?? DateTime.now(),
                    priority: priority,
                    category: category,
                    isDone: widget.task?.isDone ?? false,
                  );

                  if (isEdit) {
                    context
                        .read<TaskProvider>()
                        .updateTask(widget.index!, newTask);
                  } else {
                    context.read<TaskProvider>().addTask(newTask);
                  }

                  Navigator.pop(context);
                },
                child: Text(
                  isEdit ? l10n.updateTask : l10n.addTask,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ).animate().scale(duration: 200.ms),
            ],
          ),
        ),
      ),
    );
  }
}
