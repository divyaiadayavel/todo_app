import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../providers/task_provider.dart';
import '../widgets/task_card.dart';
import 'task_form_screen.dart';
import '../l10n/app_localizations.dart';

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

    const double spacing = 16;
    const double smallSpacing = 8;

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
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 👋 HEADER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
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
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: theme.textTheme.bodyLarge?.color,
                          ),
                        ),
                        SizedBox(height: smallSpacing),
                        Text(
                          "${l10n.today}, $todayDate",
                          style: TextStyle(
                            color: theme.textTheme.bodyMedium?.color
                                ?.withOpacity(0.6),
                            fontSize: 14,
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

              SizedBox(height: spacing),

              // 🔍 SEARCH
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  style: TextStyle(
                    color: theme.textTheme.bodyMedium?.color,
                  ),
                  onChanged: (val) =>
                      setState(() => search = val.toLowerCase()),
                  decoration: InputDecoration(
                    icon: Icon(Icons.search, color: theme.colorScheme.primary),
                    hintText: l10n.searchTasks,
                    hintStyle: TextStyle(
                      color:
                          theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // 🔽 FILTER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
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
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            color: bgColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                label.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                count.toString(),
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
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

              SizedBox(height: spacing),

              // 📋 TASK LIST
              Expanded(
                child: filteredTasks.isEmpty
                    ? Center(
                        child: Text(
                          l10n.noTasksFound,
                          style: TextStyle(
                            color: theme.textTheme.bodyMedium?.color,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: filteredTasks.length,
                        itemBuilder: (_, i) {
                          final task = filteredTasks[i];

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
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
          style: const TextStyle(color: Colors.white),
        ),
      ).animate().scale(duration: 300.ms),
    );
  }
}
