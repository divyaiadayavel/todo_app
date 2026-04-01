// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'To Do App';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get addTask => 'Add Task';

  @override
  String get updateTask => 'Update Task';

  @override
  String get editTask => 'Edit Task';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get enableDarkTheme => 'Enable dark theme';

  @override
  String get hello => 'Hello';

  @override
  String get today => 'Today';

  @override
  String get searchTasks => 'Search tasks...';

  @override
  String get all => 'All';

  @override
  String get pending => 'Pending';

  @override
  String get completed => 'Completed';

  @override
  String get noTasksFound => 'No tasks found!';

  @override
  String get taskTitle => 'Task Title';

  @override
  String get description => 'Description';

  @override
  String get dueDate => 'Due Date';

  @override
  String get pickDate => 'Pick Date >';

  @override
  String get priority => 'Priority';

  @override
  String get category => 'Category';

  @override
  String get titleRequired => 'Title is required';

  @override
  String get markAsDone => 'Mark as done';

  @override
  String get taskDeleted => 'Task deleted';

  @override
  String get undo => 'UNDO';
}
