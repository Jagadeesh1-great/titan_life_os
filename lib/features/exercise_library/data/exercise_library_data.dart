import '../domain/exercise_models.dart';

// Short aliases keep each data row on one line.
// Kind: _st strength, _wu warm-up, _sx stretch, _yg yoga, _cd cardio
// Style: _cal calisthenics, _wt weight training, _aer aerobics, _hiit HIIT,
//        _plyo plyometrics, _yoga yoga, _mob mobility
// Movement: _push, _pull, _legs, _core, _full, _flex
// Level: _b beginner, _i intermediate, _p pro, _t pro titan
// Venues: H home, G gym, O outdoor. Moves needing no equipment are tagged
//   home/outdoor (HO); gym means gym equipment or gym-based work. Warm-ups,
//   stretches and yoga are tagged HGO (they work anywhere).
// Row: (name, kind, style, movement, level, venues, equipment, sets,
//       reps, rest seconds, tip). A NEGATIVE reps value means seconds.
const _st = Kind.strength;
const _wu = Kind.warmup;
const _sx = Kind.stretch;
const _yg = Kind.yoga;
const _cd = Kind.cardio;
const _cal = Style.calisthenics;
const _wt = Style.weightTraining;
const _aer = Style.aerobics;
const _hiit = Style.hiit;
const _plyo = Style.plyometrics;
const _yoga = Style.yoga;
const _mob = Style.mobility;
const _push = Movement.push;
const _pull = Movement.pull;
const _legs = Movement.legs;
const _core = Movement.core;
const _full = Movement.full;
const _flex = Movement.flex;
const _b = Level.beginner;
const _i = Level.intermediate;
const _p = Level.pro;
const _t = Level.proTitan;

typedef _Row = (String, Kind, Style, Movement, Level, String, String, int, int, int, String);

List<ExerciseInfo> _mk(Muscle muscle, List<_Row> rows) => [
      for (final r in rows)
        ExerciseInfo(
          name: r.$1,
          muscle: muscle,
          kind: r.$2,
          style: r.$3,
          movement: r.$4,
          level: r.$5,
          venueCode: r.$6,
          equipment: r.$7,
          sets: r.$8,
          reps: r.$9.abs(),
          timed: r.$9 < 0,
          restSeconds: r.$10,
          tip: r.$11,
        ),
    ];

final List<ExerciseInfo> _chest = _mk(Muscle.chest, [
  ('Incline Push-ups', _st, _cal, _push, _b, 'HGO', 'Bench, table or wall', 3, 10, 45, 'Hands on a raised surface; easier than floor push-ups.'),
  ('Push-ups', _st, _cal, _push, _b, 'HO', 'None', 3, 10, 60, 'Hands under shoulders, body straight, chest to the floor.'),
  ('Dumbbell Floor Press', _st, _wt, _push, _b, 'HG', 'Dumbbells', 3, 10, 60, 'Lie on the floor and press up; the floor protects your shoulders.'),
  ('Machine Chest Press', _st, _wt, _push, _b, 'G', 'Chest press machine', 3, 12, 60, 'Handles at mid-chest height; press smoothly.'),
  ('Wide Push-ups', _st, _cal, _push, _i, 'HO', 'None', 3, 12, 60, 'Hands wider than shoulders to bias the outer chest.'),
  ('Decline Push-ups', _st, _cal, _push, _i, 'HGO', 'Bench or chair', 3, 10, 60, 'Feet raised; loads the upper chest and shoulders.'),
  ('Barbell Bench Press', _st, _wt, _push, _i, 'G', 'Barbell, bench', 4, 8, 90, 'Shoulder blades pinched, bar to mid-chest. Use a spotter.'),
  ('Incline Dumbbell Press', _st, _wt, _push, _i, 'HG', 'Dumbbells, incline bench', 3, 10, 75, 'Bench at about 30 degrees; press up and slightly in.'),
  ('Archer Push-ups', _st, _cal, _push, _p, 'HO', 'None', 3, 6, 75, 'Shift weight to one arm while the other stays straight.'),
  ('Clap Push-ups', _st, _plyo, _push, _p, 'HO', 'None', 3, 6, 90, 'Push explosively, clap, land with soft elbows.'),
  ('Cable Chest Fly', _st, _wt, _push, _p, 'G', 'Cable machine', 3, 12, 60, 'Slight elbow bend; bring hands together at chest height.'),
  ('Chest Dips', _st, _cal, _push, _p, 'GO', 'Parallel bars', 3, 8, 90, 'Lean forward and lower until shoulders pass elbow height.'),
  ('One-Arm Push-up', _st, _cal, _push, _t, 'HO', 'None', 3, 3, 120, 'Feet wide, hips square; progress from archer push-ups.'),
  ('Pseudo Planche Push-ups', _st, _cal, _push, _t, 'HO', 'None', 3, 6, 120, 'Hands by the hips and lean far forward; needs strong wrists.'),
  ('Weighted Chest Dips', _st, _wt, _push, _t, 'GO', 'Dip belt, parallel bars', 4, 6, 120, 'Add load gradually and keep strict form.'),
]);

final List<ExerciseInfo> _back = _mk(Muscle.back, [
  ('Resistance Band Row', _st, _wt, _pull, _b, 'HGO', 'Resistance band', 3, 12, 45, 'Anchor the band; pull elbows back and squeeze the shoulder blades.'),
  ('Inverted Row', _st, _cal, _pull, _b, 'HGO', 'Low bar or sturdy table', 3, 8, 60, 'Body straight; pull your chest to the bar.'),
  ('Lat Pulldown', _st, _wt, _pull, _b, 'G', 'Lat pulldown machine', 3, 12, 60, 'Pull the bar to your upper chest with elbows down.'),
  ('Seated Cable Row', _st, _wt, _pull, _b, 'G', 'Cable row machine', 3, 12, 60, 'Chest tall; pull the handle to your belly.'),
  ('Assisted Pull-ups', _st, _cal, _pull, _b, 'G', 'Assisted pull-up machine or band', 3, 6, 90, 'Use enough help for clean reps, then reduce it over time.'),
  ('Dumbbell One-Arm Row', _st, _wt, _pull, _i, 'HG', 'Dumbbell, bench', 3, 10, 60, 'Flat back; drive the elbow toward your hip.'),
  ('Pull-ups', _st, _cal, _pull, _i, 'HGO', 'Pull-up bar', 3, 6, 90, 'Overhand grip, chest toward the bar, control the way down.'),
  ('Chin-ups', _st, _cal, _pull, _i, 'HGO', 'Pull-up bar', 3, 6, 90, 'Underhand grip; works the back and biceps.'),
  ('Barbell Bent-Over Row', _st, _wt, _pull, _p, 'G', 'Barbell', 4, 8, 90, 'Hinge to about 45 degrees and pull the bar to your lower ribs.'),
  ('Wide-Grip Pull-ups', _st, _cal, _pull, _p, 'HGO', 'Pull-up bar', 3, 8, 90, 'Hands wider than shoulders to target the lats.'),
  ('Weighted Pull-ups', _st, _wt, _pull, _t, 'GO', 'Pull-up bar, dip belt', 4, 6, 120, 'Add weight only when bodyweight reps feel strong.'),
  ('Archer Pull-ups', _st, _cal, _pull, _t, 'HGO', 'Pull-up bar', 3, 5, 120, 'Pull toward one hand while the other arm extends.'),
  ('Muscle-ups', _st, _cal, _pull, _t, 'GO', 'Pull-up bar or rings', 3, 3, 150, 'Explosive pull, then transition and press over the bar.'),
  ('Tuck Front Lever', _st, _cal, _pull, _t, 'GO', 'Pull-up bar or rings', 3, -10, 120, 'Hang with the body horizontal and knees tucked.'),
]);

final List<ExerciseInfo> _shoulders = _mk(Muscle.shoulders, [
  ('Dumbbell Shoulder Press', _st, _wt, _push, _b, 'HG', 'Dumbbells', 3, 10, 60, 'Press overhead without arching your lower back.'),
  ('Lateral Raises', _st, _wt, _push, _b, 'HG', 'Light dumbbells', 3, 12, 45, 'Raise arms to shoulder height with soft elbows.'),
  ('Front Raises', _st, _wt, _push, _b, 'HG', 'Light dumbbells', 3, 12, 45, 'Lift to eye level, slow and controlled.'),
  ('Pike Push-ups', _st, _cal, _push, _i, 'HO', 'None', 3, 8, 60, 'Hips high in an inverted V; lower your head toward the floor.'),
  ('Rear Delt Fly', _st, _wt, _pull, _i, 'HG', 'Dumbbells', 3, 12, 45, 'Hinge forward and open the arms wide.'),
  ('Face Pulls', _st, _wt, _pull, _i, 'G', 'Cable and rope', 3, 15, 45, 'Pull the rope to your face with high elbows; great for posture.'),
  ('Barbell Overhead Press', _st, _wt, _push, _i, 'G', 'Barbell', 4, 8, 90, 'Brace your core and press the bar straight overhead.'),
  ('Arnold Press', _st, _wt, _push, _p, 'HG', 'Dumbbells', 3, 10, 75, 'Rotate palms from facing you to facing forward as you press.'),
  ('Elevated Pike Push-ups', _st, _cal, _push, _p, 'HGO', 'Bench or box', 3, 8, 75, 'Feet raised to load the shoulders more.'),
  ('Wall Handstand Push-ups', _st, _cal, _push, _p, 'HO', 'Wall', 3, 5, 120, 'Kick up to the wall and lower your head with control.'),
  ('Wall Handstand Hold', _st, _cal, _push, _p, 'HO', 'Wall', 3, -30, 60, 'Stack wrists, shoulders and hips; squeeze your glutes.'),
  ('Freestanding Handstand Push-ups', _st, _cal, _push, _t, 'HO', 'None', 3, 3, 150, 'Only after a solid freestanding handstand.'),
]);

final List<ExerciseInfo> _biceps = _mk(Muscle.biceps, [
  ('Dumbbell Biceps Curl', _st, _wt, _pull, _b, 'HG', 'Dumbbells', 3, 12, 45, 'Keep elbows pinned to your sides.'),
  ('Hammer Curl', _st, _wt, _pull, _b, 'HG', 'Dumbbells', 3, 12, 45, 'Palms face each other; also builds the forearms.'),
  ('Resistance Band Curl', _st, _wt, _pull, _b, 'HGO', 'Resistance band', 3, 15, 45, 'Stand on the band and curl up slowly.'),
  ('Concentration Curl', _st, _wt, _pull, _i, 'HG', 'Dumbbell', 3, 10, 45, 'Elbow braced on your thigh; squeeze at the top.'),
  ('Barbell Curl', _st, _wt, _pull, _i, 'G', 'Barbell', 3, 10, 60, 'No swinging; lower for a slow count of three.'),
  ('Preacher Curl', _st, _wt, _pull, _i, 'G', 'Preacher bench, bar', 3, 10, 60, 'Arms supported on the pad to isolate the biceps.'),
  ('Bodyweight Biceps Curl', _st, _cal, _pull, _i, 'HGO', 'Low bar', 3, 8, 60, 'Underhand grip under a low bar; curl your body up.'),
  ('Incline Dumbbell Curl', _st, _wt, _pull, _p, 'G', 'Dumbbells, incline bench', 3, 10, 60, 'Arms hang back for a deep stretch.'),
  ('21s Barbell Curl', _st, _wt, _pull, _p, 'G', 'Barbell', 3, 21, 90, '7 lower half, 7 upper half, 7 full reps.'),
  ('One-Arm Chin-up Negatives', _st, _cal, _pull, _t, 'HGO', 'Pull-up bar', 3, 3, 150, 'Lower yourself on one arm for 5 seconds.'),
]);

final List<ExerciseInfo> _triceps = _mk(Muscle.triceps, [
  ('Bench Dips', _st, _cal, _push, _b, 'HG', 'Bench or chair', 3, 10, 45, 'Hands on the edge, elbows back, lower to 90 degrees.'),
  ('Triceps Pushdown', _st, _wt, _push, _b, 'G', 'Cable machine', 3, 12, 45, 'Elbows fixed at your sides; push down and squeeze.'),
  ('Overhead Dumbbell Extension', _st, _wt, _push, _b, 'HG', 'Dumbbell', 3, 12, 45, 'Lower the weight behind your head with elbows pointing up.'),
  ('Diamond Push-ups', _st, _cal, _push, _i, 'HO', 'None', 3, 8, 60, 'Hands form a diamond under your chest.'),
  ('Skull Crushers', _st, _wt, _push, _i, 'G', 'EZ bar or dumbbells, bench', 3, 10, 60, 'Lower toward your forehead, elbows steady.'),
  ('Close-Grip Bench Press', _st, _wt, _push, _p, 'G', 'Barbell, bench', 4, 8, 90, 'Hands shoulder-width apart; elbows tucked.'),
  ('Parallel Bar Dips', _st, _cal, _push, _p, 'GO', 'Parallel bars', 3, 8, 90, 'Stay upright to emphasise the triceps.'),
  ('Bodyweight Triceps Extension', _st, _cal, _push, _p, 'HGO', 'Low bar or sturdy table', 3, 8, 75, 'Hands on the bar, lower your head past it, extend.'),
  ('Korean Dips', _st, _cal, _push, _t, 'GO', 'Single bar', 3, 5, 120, 'Dip with the bar behind you; strong shoulders required.'),
  ('Ring Dips', _st, _cal, _push, _t, 'GO', 'Gymnastic rings', 3, 5, 120, 'Keep the rings close to your body and turned out.'),
]);

final List<ExerciseInfo> _forearms = _mk(Muscle.forearms, [
  ('Wrist Curls', _st, _wt, _pull, _b, 'HG', 'Dumbbells', 3, 15, 30, 'Forearms resting on your thighs, palms up.'),
  ('Reverse Wrist Curls', _st, _wt, _pull, _b, 'HG', 'Dumbbells', 3, 15, 30, 'Same as wrist curls with palms down.'),
  ('Dead Hang', _st, _cal, _pull, _b, 'HGO', 'Pull-up bar', 3, -30, 45, 'Hang with shoulders active; builds grip strength.'),
  ("Farmer's Walk", _st, _wt, _full, _i, 'HGO', 'Heavy dumbbells or kettlebells', 3, -40, 60, 'Walk tall with a firm grip and braced core.'),
  ('Plate Pinch Hold', _st, _wt, _pull, _p, 'G', 'Weight plates', 3, -30, 60, 'Pinch two plates together smooth side out.'),
  ('One-Arm Dead Hang', _st, _cal, _pull, _t, 'HGO', 'Pull-up bar', 3, -20, 90, 'Keep the shoulder engaged, not shrugged.'),
]);

final List<ExerciseInfo> _abs = _mk(Muscle.abs, [
  ('Crunches', _st, _cal, _core, _b, 'HO', 'None', 3, 15, 30, 'Lift shoulders only; do not pull on your neck.'),
  ('Dead Bug', _st, _cal, _core, _b, 'HO', 'None', 3, 10, 30, 'Lower back stays flat as opposite arm and leg extend.'),
  ('Plank', _st, _cal, _core, _b, 'HO', 'None', 3, -30, 45, 'Straight line from head to heels; squeeze glutes and abs.'),
  ('Mountain Climbers', _cd, _hiit, _core, _b, 'HO', 'None', 3, -30, 45, 'Drive knees toward your chest at a steady pace.'),
  ('Lying Leg Raises', _st, _cal, _core, _i, 'HO', 'None', 3, 12, 45, 'Lower legs slowly without arching your back.'),
  ('V-Ups', _st, _cal, _core, _i, 'HO', 'None', 3, 10, 45, 'Reach hands to toes at the top.'),
  ('Hollow Body Hold', _st, _cal, _core, _i, 'HO', 'None', 3, -20, 45, 'Lower back pressed down, arms and legs extended.'),
  ('Cable Crunch', _st, _wt, _core, _i, 'G', 'Cable machine and rope', 3, 15, 45, 'Round your spine and bring elbows to knees.'),
  ('Hanging Knee Raises', _st, _cal, _core, _i, 'GO', 'Pull-up bar', 3, 10, 60, 'Avoid swinging; lift knees to hip height.'),
  ('Ab Wheel Rollout', _st, _wt, _core, _p, 'HG', 'Ab wheel', 3, 8, 75, 'Brace hard and roll out only as far as you can control.'),
  ('Hanging Leg Raises', _st, _cal, _core, _p, 'GO', 'Pull-up bar', 3, 10, 75, 'Straight legs up to the bar level.'),
  ('Toes-to-Bar', _st, _cal, _core, _p, 'GO', 'Pull-up bar', 3, 8, 90, 'Control the swing and touch the bar with your toes.'),
  ('L-Sit Hold', _st, _cal, _core, _p, 'HGO', 'Parallettes, bars or floor', 3, -15, 60, 'Press down through your hands, legs straight and lifted.'),
  ('Dragon Flag', _st, _cal, _core, _t, 'HG', 'Bench', 3, 5, 120, 'Keep the body rigid and lower slowly.'),
  ('Windshield Wipers', _st, _cal, _core, _t, 'GO', 'Pull-up bar', 3, 8, 120, 'Legs together, sweep side to side with control.'),
]);

final List<ExerciseInfo> _obliques = _mk(Muscle.obliques, [
  ('Side Plank', _st, _cal, _core, _b, 'HO', 'None', 3, -20, 30, 'Stack your feet and lift hips in line with your body.'),
  ('Bicycle Crunch', _st, _cal, _core, _b, 'HO', 'None', 3, 20, 30, 'Rotate your torso, elbow to opposite knee.'),
  ('Russian Twist', _st, _cal, _core, _i, 'HGO', 'Optional weight', 3, 20, 45, 'Lean back slightly and rotate from the ribs.'),
  ('Cable Woodchopper', _st, _wt, _core, _i, 'G', 'Cable machine', 3, 12, 45, 'Pull diagonally across your body, pivot your feet.'),
  ('Suitcase Carry', _st, _wt, _core, _i, 'HGO', 'One heavy dumbbell', 3, -40, 60, 'Walk tall without leaning to the loaded side.'),
  ('Side Plank with Leg Lift', _st, _cal, _core, _p, 'HO', 'None', 3, 10, 45, 'Lift the top leg while holding the side plank.'),
  ('Landmine Rotation', _st, _wt, _core, _p, 'G', 'Barbell in a landmine holder', 3, 10, 60, 'Arc the bar side to side with straight arms.'),
  ('Hanging Oblique Raises', _st, _cal, _core, _t, 'GO', 'Pull-up bar', 3, 8, 90, 'Bring both knees up toward one elbow, then switch.'),
]);

final List<ExerciseInfo> _lowerBack = _mk(Muscle.lowerBack, [
  ('Superman Hold', _st, _cal, _core, _b, 'HO', 'None', 3, -20, 30, 'Lift arms and legs together and breathe steadily.'),
  ('Bird Dog', _st, _cal, _core, _b, 'HO', 'None', 3, 10, 30, 'Opposite arm and leg extend while your hips stay level.'),
  ('Back Extension', _st, _wt, _core, _i, 'G', 'Back extension bench', 3, 12, 45, 'Hinge at the hips and rise to a straight line.'),
  ('Good Mornings', _st, _wt, _pull, _p, 'G', 'Barbell', 3, 10, 75, 'Soft knees, push hips back, flat spine.'),
  ('Barbell Deadlift', _st, _wt, _pull, _p, 'G', 'Barbell and plates', 4, 5, 120, 'Bar over mid-foot, flat back, drive through the floor.'),
  ('Reverse Hyperextension', _st, _wt, _pull, _p, 'G', 'Reverse hyper bench', 3, 12, 60, 'Swing legs up with control, no momentum.'),
]);

final List<ExerciseInfo> _glutes = _mk(Muscle.glutes, [
  ('Glute Bridge', _st, _cal, _legs, _b, 'HO', 'None', 3, 15, 45, 'Drive through your heels and squeeze at the top.'),
  ('Donkey Kicks', _st, _cal, _legs, _b, 'HO', 'None', 3, 15, 30, 'Kick up with a bent knee, hips square.'),
  ('Fire Hydrants', _st, _cal, _legs, _b, 'HO', 'None', 3, 15, 30, 'Lift the knee out to the side without rotating the torso.'),
  ('Frog Pumps', _st, _cal, _legs, _b, 'HO', 'None', 3, 20, 30, 'Soles together; pump hips up from the floor.'),
  ('Sumo Squat', _st, _wt, _legs, _b, 'HG', 'Dumbbell (optional)', 3, 12, 60, 'Wide stance, toes out, sit between your legs.'),
  ('Reverse Lunge', _st, _cal, _legs, _i, 'HO', 'None', 3, 10, 60, 'Step back and keep your front heel planted.'),
  ('Single-Leg Glute Bridge', _st, _cal, _legs, _i, 'HO', 'None', 3, 10, 45, 'One leg extended; hips stay level.'),
  ('Hip Thrust', _st, _wt, _legs, _i, 'HG', 'Bench, dumbbell or barbell', 3, 12, 60, 'Upper back on the bench, chin tucked, full hip extension.'),
  ('Cable Kickback', _st, _wt, _legs, _i, 'G', 'Cable machine and ankle strap', 3, 12, 45, 'Kick straight back without arching the spine.'),
  ('Curtsy Lunge', _st, _cal, _legs, _i, 'HO', 'None', 3, 10, 60, 'Step diagonally behind and lower under control.'),
  ('Barbell Hip Thrust', _st, _wt, _legs, _p, 'G', 'Barbell, bench, pad', 4, 8, 90, 'Pause at the top for one second.'),
  ('Single-Leg Hip Thrust (Weighted)', _st, _wt, _legs, _t, 'HG', 'Bench and dumbbell', 3, 8, 90, 'Load one leg at a time with a steady tempo.'),
]);

final List<ExerciseInfo> _quads = _mk(Muscle.quads, [
  ('Bodyweight Squat', _st, _cal, _legs, _b, 'HO', 'None', 3, 15, 45, 'Chest up, knees track over toes, hips below knees.'),
  ('Wall Sit', _st, _cal, _legs, _b, 'HO', 'Wall', 3, -30, 45, 'Thighs parallel to the floor, back flat on the wall.'),
  ('Goblet Squat', _st, _wt, _legs, _b, 'HG', 'Dumbbell or kettlebell', 3, 12, 60, 'Hold the weight at your chest and sit deep.'),
  ('Step-ups', _st, _cal, _legs, _b, 'HGO', 'Bench, step or sturdy box', 3, 10, 60, 'Drive through the heel of the leading leg.'),
  ('Leg Press', _st, _wt, _legs, _b, 'G', 'Leg press machine', 3, 12, 75, 'Feet shoulder-width, do not lock your knees.'),
  ('Leg Extension', _st, _wt, _legs, _b, 'G', 'Leg extension machine', 3, 12, 60, 'Pause for a second at full extension.'),
  ('Walking Lunges', _st, _cal, _legs, _i, 'HO', 'None', 3, 20, 60, 'Long steps, torso upright.'),
  ('Jump Squats', _st, _plyo, _legs, _i, 'HO', 'None', 3, 12, 60, 'Land softly and go straight into the next rep.'),
  ('Barbell Back Squat', _st, _wt, _legs, _i, 'G', 'Barbell, rack', 4, 8, 120, 'Brace, sit between your hips, drive up. Use safety bars.'),
  ('Bulgarian Split Squat', _st, _wt, _legs, _p, 'HG', 'Bench, dumbbells optional', 3, 8, 90, 'Rear foot on a bench, lower straight down.'),
  ('Front Squat', _st, _wt, _legs, _p, 'G', 'Barbell, rack', 4, 6, 120, 'Elbows high, torso upright.'),
  ('Pistol Squat', _st, _cal, _legs, _t, 'HO', 'None', 3, 3, 120, 'Single-leg squat with the other leg extended; use support at first.'),
  ('Shrimp Squat', _st, _cal, _legs, _t, 'HO', 'None', 3, 4, 120, 'Hold the rear foot and lower the knee toward the floor.'),
]);

final List<ExerciseInfo> _hamstrings = _mk(Muscle.hamstrings, [
  ('Hamstring Walkouts', _st, _cal, _legs, _b, 'HO', 'None', 3, 8, 45, 'From a bridge, walk your feet out and back.'),
  ('Hamstring Curl Machine', _st, _wt, _legs, _b, 'G', 'Leg curl machine', 3, 12, 60, 'Curl smoothly and control the return.'),
  ('Sliding Hamstring Curl', _st, _cal, _legs, _i, 'HG', 'Towel or sliders', 3, 10, 60, 'Bridge up and slide your heels away and back.'),
  ('Romanian Deadlift', _st, _wt, _legs, _i, 'HG', 'Dumbbells or barbell', 3, 10, 90, 'Push hips back with a flat back until you feel a hamstring stretch.'),
  ('Single-Leg Romanian Deadlift', _st, _wt, _legs, _p, 'HG', 'Dumbbell (optional)', 3, 8, 75, 'Hinge on one leg with hips square.'),
  ('Nordic Hamstring Curl', _st, _cal, _legs, _t, 'HGO', 'Anchor for your heels', 3, 4, 120, 'Lower your body forward as slowly as you can.'),
  ('Glute-Ham Raise', _st, _wt, _legs, _t, 'G', 'GHR machine', 3, 6, 120, 'Curl up using hamstrings and glutes together.'),
]);

final List<ExerciseInfo> _calves = _mk(Muscle.calves, [
  ('Standing Calf Raise', _st, _cal, _legs, _b, 'HGO', 'Step (optional)', 3, 15, 30, 'Rise high, pause, lower fully.'),
  ('Seated Calf Raise', _st, _wt, _legs, _b, 'G', 'Seated calf machine', 3, 15, 30, 'Slow tempo, full range of motion.'),
  ('Single-Leg Calf Raise', _st, _cal, _legs, _i, 'HGO', 'Step', 3, 12, 45, 'Hold a wall for balance only.'),
  ('Pogo Hops', _st, _plyo, _legs, _p, 'HO', 'None', 3, -30, 45, 'Stay light on the balls of your feet with stiff ankles.'),
  ('Weighted Single-Leg Calf Raise', _st, _wt, _legs, _p, 'HG', 'Dumbbell, step', 3, 10, 60, 'Add load slowly and keep a full stretch at the bottom.'),
]);

final List<ExerciseInfo> _traps = _mk(Muscle.traps, [
  ('Y-Raise', _st, _wt, _pull, _b, 'HG', 'Light dumbbells', 3, 12, 45, 'Raise arms in a Y shape with thumbs up.'),
  ('Dumbbell Shrugs', _st, _wt, _pull, _b, 'HG', 'Dumbbells', 3, 12, 45, 'Lift shoulders straight up, no rolling.'),
  ('Scapular Pull-ups', _st, _cal, _pull, _i, 'HGO', 'Pull-up bar', 3, 10, 45, 'Hang and pull your shoulder blades down without bending the elbows.'),
  ('Barbell Shrugs', _st, _wt, _pull, _i, 'G', 'Barbell', 3, 12, 60, 'Pause at the top for a second.'),
  ('Upright Row', _st, _wt, _pull, _i, 'G', 'Barbell or dumbbells', 3, 10, 60, 'Pull to chest height with elbows leading.'),
  ('Rack Pull', _st, _wt, _pull, _p, 'G', 'Barbell, rack', 4, 5, 120, 'Pull from knee height and lock out with your upper back.'),
]);

// Full-body strength plus cardio (aerobics, HIIT, outdoor work).
final List<ExerciseInfo> _fullBody = _mk(Muscle.fullBody, [
  ('Bear Crawl', _st, _cal, _full, _b, 'HO', 'None', 3, -30, 45, 'Knees hover just above the floor; move opposite hand and foot.'),
  ('Burpees', _cd, _hiit, _full, _i, 'HO', 'None', 3, 10, 60, 'Chest to the floor, then jump up with a clap overhead.'),
  ('Dumbbell Thrusters', _st, _wt, _full, _i, 'HG', 'Dumbbells', 3, 10, 75, 'Squat and press overhead in one flowing movement.'),
  ('Kettlebell Swing', _st, _wt, _full, _i, 'HG', 'Kettlebell', 4, 15, 60, 'Snap your hips forward; the arms just guide the bell.'),
  ('Medicine Ball Slam', _st, _plyo, _full, _i, 'G', 'Medicine ball', 3, 10, 60, 'Reach tall, then slam the ball down hard.'),
  ('Skater Jumps', _cd, _plyo, _legs, _i, 'HO', 'None', 3, -30, 45, 'Leap side to side and land on one leg.'),
  ('Box Jumps', _st, _plyo, _legs, _i, 'HG', 'Sturdy box', 3, 8, 75, 'Swing arms, land softly, step down.'),
  ('Turkish Get-up', _st, _wt, _full, _p, 'HG', 'Kettlebell or dumbbell', 3, 3, 90, 'Keep your eyes on the weight through every step.'),
  ('Barbell Clean and Press', _st, _wt, _full, _p, 'G', 'Barbell', 4, 5, 120, 'Explosive pull, catch at the shoulders, press overhead.'),
  ('Sled Push', _st, _wt, _full, _p, 'GO', 'Sled', 4, -20, 90, 'Low hips, drive with your legs.'),
  ('Man Makers', _st, _hiit, _full, _t, 'HG', 'Dumbbells', 3, 6, 90, 'Burpee with a row on each hand, then stand and press.'),
  ('Tire Flip', _st, _wt, _full, _t, 'O', 'Large tire', 4, 5, 120, 'Lift with your legs, then drive the tire over.'),
  ('Brisk Walking', _cd, _aer, _full, _b, 'HO', 'None', 1, -1800, 0, 'Fast enough that you can talk but not sing.'),
  ('Jogging', _cd, _aer, _legs, _b, 'GO', 'None', 1, -1200, 0, 'Easy, steady pace; breathe through your nose and mouth.'),
  ('Jumping Jacks', _cd, _aer, _full, _b, 'HO', 'None', 3, -45, 30, 'Land softly on the balls of your feet.'),
  ('High Knees', _cd, _aer, _legs, _b, 'HO', 'None', 3, -30, 30, 'Drive knees to hip height, pump your arms.'),
  ('Jump Rope', _cd, _aer, _full, _b, 'HGO', 'Jump rope', 3, -60, 45, 'Small hops, wrists do the turning.'),
  ('Shadow Boxing', _cd, _aer, _full, _b, 'HO', 'None', 3, -120, 45, 'Stay on your toes and keep your guard up.'),
  ('Aerobic Dance Workout', _cd, _aer, _full, _b, 'HG', 'None', 1, -1200, 0, 'Follow any upbeat music; keep moving continuously.'),
  ('Step Aerobics', _cd, _aer, _legs, _b, 'HG', 'Step or low bench', 1, -1200, 0, 'Step up and down to a steady beat.'),
  ('Stationary Cycling', _cd, _aer, _legs, _b, 'G', 'Exercise bike', 1, -1200, 0, 'Seat at hip height; keep a smooth cadence.'),
  ('Outdoor Cycling', _cd, _aer, _legs, _b, 'O', 'Bicycle, helmet', 1, -1800, 0, 'Wear a helmet and follow traffic rules.'),
  ('Elliptical Trainer', _cd, _aer, _full, _b, 'G', 'Elliptical machine', 1, -1200, 0, 'Stand tall and push and pull the handles.'),
  ('Treadmill Incline Walk', _cd, _aer, _legs, _b, 'G', 'Treadmill', 1, -1500, 0, 'Set a moderate incline and avoid holding the rails.'),
  ('Stair Climbing', _cd, _aer, _legs, _i, 'HGO', 'Stairs or stepper', 1, -900, 0, 'Step through the whole foot and keep a steady rhythm.'),
  ('Rowing Machine', _cd, _aer, _full, _i, 'G', 'Rowing machine', 1, -900, 0, 'Legs, then body, then arms; reverse on the way back.'),
  ('Swimming', _cd, _aer, _full, _i, 'GO', 'Pool', 1, -1200, 0, 'Easy laps with relaxed breathing.'),
  ('Trail Run', _cd, _aer, _legs, _i, 'O', 'Trail shoes', 1, -2400, 0, 'Shorten your stride on uneven ground.'),
  ('Long Steady Run', _cd, _aer, _legs, _p, 'O', 'Running shoes', 1, -3600, 0, 'Conversational pace; build distance gradually.'),
  ('Sprint Intervals', _cd, _hiit, _legs, _p, 'O', 'Running shoes', 8, -20, 60, 'All-out effort for each rep, walk back to recover.'),
  ('Battle Ropes', _cd, _hiit, _full, _p, 'G', 'Battle ropes', 4, -30, 45, 'Alternating waves, hips low, core tight.'),
  ('Tabata Burpees', _cd, _hiit, _full, _p, 'HO', 'None', 8, -20, 10, '20 seconds hard, 10 seconds rest, 8 rounds.'),
  ('Assault Bike Intervals', _cd, _hiit, _legs, _p, 'G', 'Air bike', 8, -20, 40, 'Push and pull the handles with every pedal stroke.'),
  ('Hill Sprints', _cd, _hiit, _legs, _t, 'O', 'A safe hill', 8, -15, 90, 'Drive your knees and walk down to recover.'),
]);

// Warm-ups: loosen up before training.
final List<ExerciseInfo> _warmups = [
  ..._mk(Muscle.shoulders, [
    ('Arm Circles', _wu, _mob, _flex, _b, 'HGO', 'None', 1, -30, 10, 'Small to large circles, forwards then backwards.'),
    ('Shoulder Rolls', _wu, _mob, _flex, _b, 'HGO', 'None', 1, -30, 10, 'Roll shoulders up, back and down slowly.'),
  ]),
  ..._mk(Muscle.back, [
    ('Band Pull-Aparts', _wu, _mob, _flex, _b, 'HGO', 'Resistance band', 2, 15, 15, 'Arms straight, pull the band apart at chest height.'),
    ('Thoracic Rotations', _wu, _mob, _flex, _b, 'HGO', 'None', 2, 8, 10, 'On hands and knees, hand behind head, rotate and open the chest.'),
  ]),
  ..._mk(Muscle.traps, [
    ('Scapular Wall Slides', _wu, _mob, _flex, _b, 'HGO', 'Wall', 2, 10, 10, 'Slide forearms up the wall keeping them in contact.'),
    ('Neck Rolls (Gentle)', _wu, _mob, _flex, _b, 'HGO', 'None', 1, -30, 10, 'Slow half-circles; never force the movement.'),
  ]),
  ..._mk(Muscle.forearms, [
    ('Wrist Circles', _wu, _mob, _flex, _b, 'HGO', 'None', 1, -30, 10, 'Circle both wrists in each direction.'),
  ]),
  ..._mk(Muscle.obliques, [
    ('Torso Twists', _wu, _mob, _flex, _b, 'HGO', 'None', 1, -30, 10, 'Feet planted, rotate smoothly side to side.'),
  ]),
  ..._mk(Muscle.lowerBack, [
    ('Cat-Cow Flow', _wu, _mob, _flex, _b, 'HGO', 'None', 1, -45, 10, 'Alternate arching and rounding your spine with your breath.'),
  ]),
  ..._mk(Muscle.glutes, [
    ('Hip Circles', _wu, _mob, _flex, _b, 'HGO', 'None', 1, -30, 10, 'Hands on hips, draw big circles with your pelvis.'),
  ]),
  ..._mk(Muscle.hamstrings, [
    ('Leg Swings', _wu, _mob, _flex, _b, 'HGO', 'None', 2, 12, 10, 'Swing each leg forward and back, then side to side.'),
  ]),
  ..._mk(Muscle.quads, [
    ('Walking Knee Hugs', _wu, _mob, _flex, _b, 'HGO', 'None', 1, 10, 10, 'Pull each knee to your chest as you walk.'),
    ('Cossack Squat Mobility', _wu, _mob, _flex, _i, 'HGO', 'None', 2, 8, 15, 'Shift side to side in a deep wide squat.'),
  ]),
  ..._mk(Muscle.calves, [
    ('Ankle Circles', _wu, _mob, _flex, _b, 'HGO', 'None', 1, -30, 10, 'Lift one foot and circle the ankle each way.'),
  ]),
  ..._mk(Muscle.fullBody, [
    ('Inchworm', _wu, _mob, _flex, _b, 'HGO', 'None', 2, 8, 15, 'Walk your hands out to a plank, then walk your feet in.'),
    ("World's Greatest Stretch", _wu, _mob, _flex, _b, 'HGO', 'None', 2, 5, 15, 'Lunge, reach and rotate toward the front knee.'),
    ('Light Jog in Place', _wu, _aer, _flex, _b, 'HGO', 'None', 1, -180, 0, 'Easy pace to raise your heart rate gently.'),
    ('Dynamic Warm-up Flow', _wu, _mob, _flex, _i, 'HGO', 'None', 1, -300, 0, 'Squats, lunges, swings and rotations linked together.'),
  ]),
];

// Stretches: hold still, breathe, never bounce. Best after training.
final List<ExerciseInfo> _stretches = [
  ..._mk(Muscle.chest, [
    ('Doorway Chest Stretch', _sx, _mob, _flex, _b, 'HGO', 'Doorway', 2, -30, 10, 'Forearm on the frame, step through until you feel a chest stretch.'),
  ]),
  ..._mk(Muscle.back, [
    ('Kneeling Lat Stretch', _sx, _mob, _flex, _b, 'HGO', 'Bench or chair', 2, -30, 10, 'Hands on a bench, sink your chest toward the floor.'),
  ]),
  ..._mk(Muscle.shoulders, [
    ('Cross-Body Shoulder Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Pull one arm across your chest with the other.'),
  ]),
  ..._mk(Muscle.biceps, [
    ('Wall Biceps Stretch', _sx, _mob, _flex, _b, 'HGO', 'Wall', 2, -30, 10, 'Palm on the wall, thumb down, turn away gently.'),
  ]),
  ..._mk(Muscle.triceps, [
    ('Overhead Triceps Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Elbow overhead, press it back with the other hand.'),
  ]),
  ..._mk(Muscle.forearms, [
    ('Wrist Flexor Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Arm straight, palm up, pull the fingers back.'),
  ]),
  ..._mk(Muscle.abs, [
    ('Cobra Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -20, 10, 'Press up from the floor, hips down, shoulders relaxed.'),
  ]),
  ..._mk(Muscle.obliques, [
    ('Standing Side Bend', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Reach one arm overhead and lean to the side.'),
    ('Seated Spinal Twist Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Sit tall and rotate gently, looking behind you.'),
  ]),
  ..._mk(Muscle.lowerBack, [
    ('Knee-to-Chest Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Lie down and hug one or both knees to your chest.'),
  ]),
  ..._mk(Muscle.glutes, [
    ('Figure-4 Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Ankle over the opposite knee, pull the thigh toward you.'),
    ('Butterfly Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Soles together, knees falling out, sit tall.'),
    ('Middle Split Progression', _sx, _mob, _flex, _t, 'HGO', 'None', 3, -60, 15, 'Sink slowly into a wide straddle; never bounce.'),
  ]),
  ..._mk(Muscle.quads, [
    ('Standing Quad Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Pull your heel toward your glute, knees together.'),
    ('Hip Flexor Lunge Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Low lunge, tuck your pelvis and push hips forward.'),
  ]),
  ..._mk(Muscle.hamstrings, [
    ('Standing Hamstring Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Heel forward, hinge at the hips with a flat back.'),
    ('Front Split Progression', _sx, _mob, _flex, _p, 'HGO', 'None', 3, -60, 15, 'Slide into the split slowly using your hands for support.'),
  ]),
  ..._mk(Muscle.calves, [
    ('Wall Calf Stretch', _sx, _mob, _flex, _b, 'HGO', 'Wall', 2, -30, 10, 'Back heel down, lean into the wall.'),
  ]),
  ..._mk(Muscle.traps, [
    ('Upper Trap Neck Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Ear toward shoulder; relax the opposite shoulder.'),
  ]),
  ..._mk(Muscle.fullBody, [
    ('Full-Body Reach and Side Stretch', _sx, _mob, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Clasp hands overhead and lean each way.'),
  ]),
];

// Yoga asanas (Sanskrit name with the common English name).
final List<ExerciseInfo> _yogaPoses = [
  ..._mk(Muscle.fullBody, [
    ('Tadasana (Mountain Pose)', _yg, _yoga, _flex, _b, 'HGO', 'Yoga mat (optional)', 1, -30, 10, 'Stand tall, feet grounded, shoulders relaxed.'),
    ('Surya Namaskar (Sun Salutation)', _yg, _yoga, _flex, _i, 'HGO', 'Yoga mat', 5, 1, 20, 'A flowing 12-step sequence; one round is one rep.'),
    ('Savasana (Corpse Pose)', _yg, _yoga, _flex, _b, 'HGO', 'Yoga mat', 1, -300, 0, 'Lie still, breathe slowly and release all tension.'),
  ]),
  ..._mk(Muscle.quads, [
    ('Vrikshasana (Tree Pose)', _yg, _yoga, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Balance on one leg, foot on the calf or thigh, never the knee.'),
    ('Virabhadrasana I (Warrior I)', _yg, _yoga, _flex, _b, 'HGO', 'Yoga mat', 2, -30, 10, 'Deep front-knee lunge with arms raised.'),
    ('Utkatasana (Chair Pose)', _yg, _yoga, _flex, _b, 'HGO', 'None', 2, -30, 10, 'Sit back as if into a chair, arms reaching up.'),
  ]),
  ..._mk(Muscle.hamstrings, [
    ('Adho Mukha Svanasana (Downward Dog)', _yg, _yoga, _flex, _b, 'HGO', 'Yoga mat', 2, -30, 10, 'Hips high, heels reaching down, spine long.'),
    ('Paschimottanasana (Seated Forward Bend)', _yg, _yoga, _flex, _b, 'HGO', 'Yoga mat', 2, -45, 10, 'Fold from the hips, keeping the spine long.'),
  ]),
  ..._mk(Muscle.abs, [
    ('Bhujangasana (Cobra Pose)', _yg, _yoga, _flex, _b, 'HGO', 'Yoga mat', 2, -20, 10, 'Lift the chest with your back muscles, elbows soft.'),
    ('Navasana (Boat Pose)', _yg, _yoga, _flex, _i, 'HGO', 'Yoga mat', 2, -20, 10, 'Balance on your sit bones with legs lifted.'),
  ]),
  ..._mk(Muscle.lowerBack, [
    ("Balasana (Child's Pose)", _yg, _yoga, _flex, _b, 'HGO', 'Yoga mat', 1, -45, 0, 'Sit back on your heels and rest your forehead down.'),
  ]),
  ..._mk(Muscle.back, [
    ('Marjaryasana-Bitilasana (Cat-Cow)', _yg, _yoga, _flex, _b, 'HGO', 'Yoga mat', 1, -45, 10, 'Move with your breath: inhale to arch, exhale to round.'),
  ]),
  ..._mk(Muscle.glutes, [
    ('Virabhadrasana II (Warrior II)', _yg, _yoga, _flex, _b, 'HGO', 'Yoga mat', 2, -30, 10, 'Wide stance, front knee over the ankle, arms extended.'),
    ('Setu Bandhasana (Bridge Pose)', _yg, _yoga, _flex, _b, 'HGO', 'Yoga mat', 2, -30, 10, 'Lift hips with feet hip-width apart.'),
    ('Malasana (Yogi Squat)', _yg, _yoga, _flex, _i, 'HGO', 'Yoga mat', 2, -45, 10, 'Deep squat with palms together at the chest.'),
    ('Eka Pada Rajakapotasana (Pigeon Pose)', _yg, _yoga, _flex, _i, 'HGO', 'Yoga mat', 2, -45, 10, 'Front shin across the mat, fold forward.'),
  ]),
  ..._mk(Muscle.obliques, [
    ('Trikonasana (Triangle Pose)', _yg, _yoga, _flex, _b, 'HGO', 'Yoga mat', 2, -30, 10, 'Reach sideways and long; open the chest to the ceiling.'),
    ('Ardha Matsyendrasana (Half Spinal Twist)', _yg, _yoga, _flex, _i, 'HGO', 'Yoga mat', 2, -30, 10, 'Sit tall and twist from the middle of your spine.'),
  ]),
  ..._mk(Muscle.triceps, [
    ('Chaturanga Dandasana', _yg, _yoga, _flex, _i, 'HGO', 'Yoga mat', 3, -15, 15, 'Low plank with elbows hugging your ribs.'),
  ]),
  ..._mk(Muscle.forearms, [
    ('Bakasana (Crow Pose)', _yg, _yoga, _flex, _p, 'HGO', 'Yoga mat', 3, -15, 30, 'Knees on the backs of your arms, gaze forward.'),
  ]),
  ..._mk(Muscle.shoulders, [
    ('Urdhva Dhanurasana (Wheel Pose)', _yg, _yoga, _flex, _p, 'HGO', 'Yoga mat', 3, -15, 30, 'Press up into a full backbend; build shoulder mobility first.'),
    ('Sirsasana (Headstand)', _yg, _yoga, _flex, _t, 'HGO', 'Wall nearby', 3, -30, 60, 'Take the weight in your forearms, not your neck.'),
    ('Pincha Mayurasana (Forearm Stand)', _yg, _yoga, _flex, _t, 'HGO', 'Wall nearby', 3, -20, 60, 'Forearms down, shoulders stacked over the elbows.'),
  ]),
];

/// Every exercise in the library, in a stable order.
final List<ExerciseInfo> kExerciseLibrary = List.unmodifiable([
  ..._chest,
  ..._back,
  ..._shoulders,
  ..._biceps,
  ..._triceps,
  ..._forearms,
  ..._abs,
  ..._obliques,
  ..._lowerBack,
  ..._glutes,
  ..._quads,
  ..._hamstrings,
  ..._calves,
  ..._traps,
  ..._fullBody,
  ..._warmups,
  ..._stretches,
  ..._yogaPoses,
]);
