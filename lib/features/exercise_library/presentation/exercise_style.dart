import 'package:flutter/material.dart';

import '../domain/exercise_models.dart';

Color levelColor(Level level) => switch (level) {
      Level.beginner => const Color(0xFF4CD964),
      Level.intermediate => const Color(0xFF3DA9FF),
      Level.pro => const Color(0xFFFF6A3D),
      Level.proTitan => const Color(0xFFFFC53D),
    };

IconData kindIcon(Kind kind) => switch (kind) {
      Kind.strength => Icons.fitness_center,
      Kind.warmup => Icons.whatshot_outlined,
      Kind.stretch => Icons.accessibility_new,
      Kind.yoga => Icons.self_improvement,
      Kind.cardio => Icons.directions_run,
    };

IconData venueIcon(Venue venue) => switch (venue) {
      Venue.home => Icons.home_outlined,
      Venue.gym => Icons.fitness_center,
      Venue.outdoor => Icons.park_outlined,
    };
