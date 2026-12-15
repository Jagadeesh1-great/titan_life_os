import 'package:flutter/material.dart';

import '../features/exercise_library/application/exercise_library_controller.dart';
import '../features/exercise_library/data/exercise_repository.dart';
import '../features/exercise_library/presentation/exercise_library_screen.dart';
import '../features/home/home_screen.dart';
import 'app_shell.dart';
import 'theme.dart';

class TitanApp extends StatefulWidget {
  const TitanApp({super.key, this.exerciseRepository = const StaticExerciseRepository()});

  /// Injectable so tests can supply failing or slow repositories.
  final ExerciseRepository exerciseRepository;

  @override
  State<TitanApp> createState() => _TitanAppState();
}

class _TitanAppState extends State<TitanApp> {
  late final ExerciseLibraryController _library;

  @override
  void initState() {
    super.initState();
    _library = ExerciseLibraryController(widget.exerciseRepository)..load();
  }

  @override
  void dispose() {
    _library.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Titan Life OS',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: AppShell(
        destinations: [
          AppDestination(
            label: 'Home',
            icon: Icons.home_outlined,
            selectedIcon: Icons.home,
            builder: (context, goTo) => HomeScreen(
              libraryController: _library,
              onOpenExercises: () => goTo(1),
            ),
          ),
          AppDestination(
            label: 'Exercises',
            icon: Icons.fitness_center_outlined,
            selectedIcon: Icons.fitness_center,
            builder: (context, goTo) => ExerciseLibraryScreen(controller: _library),
          ),
        ],
      ),
    );
  }
}
