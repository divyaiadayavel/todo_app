import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../models/task.dart';
import '../providers/task_provider.dart';
import '../l10n/app_localizations.dart'; // ✅ ADDED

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
      padding: const EdgeInsets.symmetric(horizontal: 12),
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
    final l10n = AppLocalizations.of(context)!; // ✅ ADDED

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
          isEdit ? l10n.editTask : l10n.addTask, // ✅ UPDATED
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: theme.textTheme.bodyLarge?.color,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // 📝 TITLE
              buildInputBox(
                theme: theme,
                child: Row(
                  children: [
                    Icon(Icons.task, color: theme.colorScheme.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: titleController,
                        style: TextStyle(
                          color: theme.textTheme.bodyMedium?.color,
                        ),
                        decoration: InputDecoration(
                          hintText: l10n.taskTitle, // ✅ UPDATED
                          hintStyle: TextStyle(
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

              const SizedBox(height: 12),

              // 📝 DESCRIPTION
              buildInputBox(
                theme: theme,
                child: Row(
                  children: [
                    Icon(Icons.notes, color: theme.colorScheme.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: descController,
                        style: TextStyle(
                          color: theme.textTheme.bodyMedium?.color,
                        ),
                        decoration: InputDecoration(
                          hintText: l10n.description, // ✅ UPDATED
                          hintStyle: TextStyle(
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

              const SizedBox(height: 12),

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
                          const SizedBox(width: 10),
                          Text(
                            selectedDate == null
                                ? l10n.dueDate // ✅ UPDATED
                                : DateFormat("MMM dd, yyyy")
                                    .format(selectedDate!),
                            style: TextStyle(
                              color: theme.textTheme.bodyMedium?.color,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        l10n.pickDate, // ✅ UPDATED
                        style: TextStyle(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // 🚩 PRIORITY
              buildInputBox(
                theme: theme,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.flag, color: theme.colorScheme.primary),
                        const SizedBox(width: 10),
                        Text(
                          l10n.priority, // ✅ UPDATED
                          style: TextStyle(
                            color: theme.textTheme.bodyMedium?.color,
                          ),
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
                            p.name.toUpperCase(), // (unchanged as requested)
                            style: TextStyle(
                              color: theme.textTheme.bodyMedium?.color,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) => setState(() => priority = val!),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // 📂 CATEGORY
              buildInputBox(
                theme: theme,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.category, color: theme.colorScheme.primary),
                        const SizedBox(width: 10),
                        Text(
                          l10n.category, // ✅ UPDATED
                          style: TextStyle(
                            color: theme.textTheme.bodyMedium?.color,
                          ),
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
                            c.name.toUpperCase(), // (unchanged as requested)
                            style: TextStyle(
                              color: theme.textTheme.bodyMedium?.color,
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) => setState(() => category = val!),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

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
                      SnackBar(content: Text(l10n.titleRequired)), // ✅ UPDATED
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
                  isEdit ? l10n.updateTask : l10n.addTask, // ✅ UPDATED
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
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
