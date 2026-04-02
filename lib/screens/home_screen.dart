import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../providers/task_provider.dart';
import '../widgets/task_card.dart';
import 'task_form_screen.dart';
import '../l10n/app_localizations.dart';
import '../core/constants/spacing.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String filter = "all";
  String search = "";

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final tasks = provider.tasks;

    final l10n = AppLocalizations.of(context)!;
    final todayDate = DateFormat("MMM dd").format(DateTime.now());

    final theme = Theme.of(context);

    final filteredTasks = tasks.where((task) {
      final matchesSearch = task.title.toLowerCase().contains(search);

      if (filter == "pending") return !task.isDone && matchesSearch;
      if (filter == "completed") return task.isDone && matchesSearch;

      return matchesSearch;
    }).toList();

    final done = tasks.where((t) => t.isDone).length;
    final pending = tasks.length - done;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 👋 HEADER
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(AppSpacing.md), // ✅ FIXED
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${l10n.hello}, Divya",
                          style: theme.textTheme.headlineMedium,
                        ),
                        AppSpacing.hSmall,
                        Text(
                          "${l10n.today}, $todayDate",
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.textTheme.bodyMedium?.color
                                ?.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                    const CircleAvatar(
                      radius: 20,
                      backgroundImage:
                          AssetImage('assets/images/profile-pic.jpg'),
                    ),
                  ],
                ),
              ),

              AppSpacing.hMedium,

              // 🔍 SEARCH
              Container(
                width: double.infinity,
                padding:
                    EdgeInsets.symmetric(horizontal: AppSpacing.md), // ✅ FIXED
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  style: theme.textTheme.bodyMedium,
                  onChanged: (val) =>
                      setState(() => search = val.toLowerCase()),
                  decoration: InputDecoration(
                    icon: Icon(Icons.search, color: theme.colorScheme.primary),
                    hintText: l10n.searchTasks,
                    hintStyle: theme.textTheme.bodyMedium?.copyWith(
                      color:
                          theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),

              AppSpacing.hSmall,

              // 🔽 FILTER
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(AppSpacing.sm), // ✅ FIXED
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: ["all", "pending", "completed"].map((f) {
                    int count = 0;
                    if (f == "all") count = tasks.length;
                    if (f == "pending") count = pending;
                    if (f == "completed") count = done;

                    Color bgColor;
                    if (f == "all") {
                      bgColor = theme.colorScheme.primary;
                    } else if (f == "pending") {
                      bgColor = Colors.orange;
                    } else {
                      bgColor = Colors.green;
                    }

                    String label = "";
                    if (f == "all") label = l10n.all;
                    if (f == "pending") label = l10n.pending;
                    if (f == "completed") label = l10n.completed;

                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => filter = f),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          padding: EdgeInsets.symmetric(
                              vertical: AppSpacing.sm), // ✅ FIXED
                          decoration: BoxDecoration(
                            color: bgColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                label.toUpperCase(),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                count.toString(),
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              AppSpacing.hMedium,

              // 📋 TASK LIST
              Expanded(
                child: filteredTasks.isEmpty
                    ? Center(
                        child: Text(
                          l10n.noTasksFound,
                          style: theme.textTheme.bodyMedium,
                        ),
                      )
                    : ListView.builder(
                        itemCount: filteredTasks.length,
                        itemBuilder: (_, i) {
                          final task = filteredTasks[i];

                          return Padding(
                            padding: EdgeInsets.only(
                                bottom: AppSpacing.sm), // ✅ FIXED
                            child:
                                TaskCard(task: task, index: tasks.indexOf(task))
                                    .animate()
                                    .fade(duration: 300.ms)
                                    .slideY(begin: 0.3),
                          );
                        },
                      ),
              ),
            ],
          ).animate().fadeIn(duration: 500.ms),
        ),
      ),

      // 🚀 FAB
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: theme.colorScheme.primary,
        onPressed: () {
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  const TaskFormScreen(),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            ),
          );
        },
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          l10n.addTask,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.white,
          ),
        ),
      ).animate().scale(duration: 300.ms),
    );
  }
}
