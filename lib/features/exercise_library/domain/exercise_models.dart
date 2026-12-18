/// Pure-Dart models for the Exercise Library (no Flutter imports, so the
/// logic can be unit-tested anywhere).

enum Muscle {
  chest, back, shoulders, biceps, triceps, forearms, abs, obliques,
  lowerBack, glutes, quads, hamstrings, calves, traps, fullBody,
}

enum Kind { strength, warmup, stretch, yoga, cardio }

enum Style { calisthenics, weightTraining, aerobics, hiit, plyometrics, yoga, mobility }

/// How the exercise moves the body (used for Push / Pull / Legs filters).
enum Movement { push, pull, legs, core, full, flex }

enum Level { beginner, intermediate, pro, proTitan }

/// Filter chips shown to the user (Full body, Upper body, Push, Pull...).
enum BodySplit { fullBody, upper, lower, push, pull, legs, core }

enum Venue { home, gym, outdoor }

enum Environment { any, indoor, outdoor }

const _muscleLabels = <Muscle, String>{
  Muscle.chest: 'Chest', Muscle.back: 'Back', Muscle.shoulders: 'Shoulders',
  Muscle.biceps: 'Biceps', Muscle.triceps: 'Triceps', Muscle.forearms: 'Forearms',
  Muscle.abs: 'Abs', Muscle.obliques: 'Obliques', Muscle.lowerBack: 'Lower Back',
  Muscle.glutes: 'Glutes', Muscle.quads: 'Quads', Muscle.hamstrings: 'Hamstrings',
  Muscle.calves: 'Calves', Muscle.traps: 'Traps', Muscle.fullBody: 'Full Body',
};
const _kindLabels = <Kind, String>{
  Kind.strength: 'Strength', Kind.warmup: 'Warm-up', Kind.stretch: 'Stretch',
  Kind.yoga: 'Yoga', Kind.cardio: 'Cardio',
};
const _styleLabels = <Style, String>{
  Style.calisthenics: 'Calisthenics', Style.weightTraining: 'Weight Training',
  Style.aerobics: 'Aerobics', Style.hiit: 'HIIT', Style.plyometrics: 'Plyometrics',
  Style.yoga: 'Yoga', Style.mobility: 'Mobility',
};
const _levelLabels = <Level, String>{
  Level.beginner: 'Beginner', Level.intermediate: 'Intermediate',
  Level.pro: 'Pro', Level.proTitan: 'Pro Titan',
};
const _splitLabels = <BodySplit, String>{
  BodySplit.fullBody: 'Full Body', BodySplit.upper: 'Upper Body',
  BodySplit.lower: 'Lower Body', BodySplit.push: 'Push', BodySplit.pull: 'Pull',
  BodySplit.legs: 'Legs', BodySplit.core: 'Core',
};
const _venueLabels = <Venue, String>{
  Venue.home: 'Home', Venue.gym: 'Gym', Venue.outdoor: 'Outdoor',
};
const _environmentLabels = <Environment, String>{
  Environment.any: 'Any', Environment.indoor: 'Indoor', Environment.outdoor: 'Outdoor',
};

extension MuscleLabel on Muscle {
  String get label => _muscleLabels[this]!;
}

extension KindLabel on Kind {
  String get label => _kindLabels[this]!;
}

extension StyleLabel on Style {
  String get label => _styleLabels[this]!;
}

extension LevelLabel on Level {
  String get label => _levelLabels[this]!;
}

extension BodySplitLabel on BodySplit {
  String get label => _splitLabels[this]!;
}

extension VenueLabel on Venue {
  String get label => _venueLabels[this]!;
}

extension EnvironmentLabel on Environment {
  String get label => _environmentLabels[this]!;
}

const _upperMuscles = {
  Muscle.chest, Muscle.back, Muscle.shoulders, Muscle.biceps,
  Muscle.triceps, Muscle.forearms, Muscle.traps,
};
const _lowerMuscles = {Muscle.glutes, Muscle.quads, Muscle.hamstrings, Muscle.calves};
const _coreMuscles = {Muscle.abs, Muscle.obliques, Muscle.lowerBack};

String _timeLabel(int secs) => secs >= 120 ? '${(secs / 60).round()} min' : '$secs sec';

class ExerciseInfo {
  final String name;
  final Muscle muscle;
  final Kind kind;
  final Style style;
  final Movement movement;
  final Level level;

  /// Where it can be done: H = home, G = gym, O = outdoor (for example 'HGO').
  final String venueCode;
  final String equipment;
  final int sets;

  /// Reps, or seconds when [timed] is true.
  final int reps;
  final bool timed;
  final int restSeconds;
  final String tip;

  final List<Muscle>? _primaryMuscles;
  final List<Muscle> secondaryMuscles;
  final String startingPosition;
  final List<String>? _movementSteps;
  final List<String> commonMistakes;
  final List<String> safetyTips;
  final bool needsReview;

  const ExerciseInfo({
    required this.name,
    required this.muscle,
    required this.kind,
    required this.style,
    required this.movement,
    required this.level,
    required this.venueCode,
    required this.equipment,
    required this.sets,
    required this.reps,
    required this.timed,
    required this.restSeconds,
    required this.tip,
    List<Muscle>? primaryMuscles,
    List<Muscle>? secondaryMuscles,
    String? startingPosition,
    List<String>? movementSteps,
    List<String>? commonMistakes,
    List<String>? safetyTips,
    bool? needsReview,
  }) : _primaryMuscles = primaryMuscles,
       secondaryMuscles = secondaryMuscles ?? const [],
       startingPosition = startingPosition ?? 'Assume proper starting stance with braced core.',
       _movementSteps = movementSteps,
       commonMistakes = commonMistakes ?? const [],
       safetyTips = safetyTips ?? const ['Maintain controlled breathing and strict form.'],
       needsReview = needsReview ?? true;

  List<Muscle> get primaryMuscles => _primaryMuscles ?? [muscle];
  List<String> get movementSteps => _movementSteps ?? [tip];

  Set<Venue> get venues => {
        if (venueCode.contains('H')) Venue.home,
        if (venueCode.contains('G')) Venue.gym,
        if (venueCode.contains('O')) Venue.outdoor,
      };

  bool get indoor => venueCode.contains('H') || venueCode.contains('G');
  bool get outdoor => venueCode.contains('O');

  /// Short text such as '3 × 10 reps', '3 × 30 sec' or '20 min'.
  String get targetLabel {
    final amount = timed ? _timeLabel(reps) : '$reps reps';
    return sets <= 1 ? amount : '$sets × $amount';
  }

  bool matchesSplit(BodySplit split) {
    switch (split) {
      case BodySplit.fullBody:
        return muscle == Muscle.fullBody;
      case BodySplit.upper:
        return _upperMuscles.contains(muscle);
      case BodySplit.lower:
        return _lowerMuscles.contains(muscle);
      case BodySplit.core:
        return _coreMuscles.contains(muscle);
      case BodySplit.push:
        return movement == Movement.push;
      case BodySplit.pull:
        return movement == Movement.pull;
      case BodySplit.legs:
        return movement == Movement.legs;
    }
  }
}
