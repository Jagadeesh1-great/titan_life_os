import 'package:flutter/material.dart';
import '../domain/exercise_models.dart';

/// Interactive Front & Back Muscle Anatomy Widget using CustomPainter and InteractiveViewer.
class AnatomyInteractiveWidget extends StatefulWidget {
  const AnatomyInteractiveWidget({
    super.key,
    this.selectedMuscle,
    this.onMuscleSelected,
    this.primaryMuscles = const [],
    this.secondaryMuscles = const [],
    this.compact = false,
  });

  final Muscle? selectedMuscle;
  final ValueChanged<Muscle?>? onMuscleSelected;
  final List<Muscle> primaryMuscles;
  final List<Muscle> secondaryMuscles;
  final bool compact;

  @override
  State<AnatomyInteractiveWidget> createState() => _AnatomyInteractiveWidgetState();
}

class _AnatomyInteractiveWidgetState extends State<AnatomyInteractiveWidget> {
  bool _isFront = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.surface,
      elevation: 2,
      margin: widget.compact ? EdgeInsets.zero : const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    _isFront ? 'Anatomy: Front View' : 'Anatomy: Back View',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Row(
                  children: [
                    SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(value: true, label: Text('Front'), icon: Icon(Icons.accessibility, size: 16)),
                        ButtonSegment(value: false, label: Text('Back'), icon: Icon(Icons.accessibility_new, size: 16)),
                      ],
                      selected: {_isFront},
                      onSelectionChanged: (val) => setState(() => _isFront = val.first),
                      style: ButtonStyle(
                        visualDensity: VisualDensity.compact,
                        padding: MaterialStateProperty.all(const EdgeInsets.symmetric(horizontal: 8)),
                      ),
                    ),
                    if (widget.selectedMuscle != null && widget.onMuscleSelected != null) ...[
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        tooltip: 'Clear muscle filter',
                        onPressed: () => widget.onMuscleSelected!(null),
                      ),
                    ],
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: widget.compact ? 200 : 280,
              child: InteractiveViewer(
                minScale: 0.8,
                maxScale: 3.0,
                child: Center(
                  child: CustomPaint(
                    size: Size(widget.compact ? 150 : 200, widget.compact ? 200 : 280),
                    painter: _BodyAnatomyPainter(
                      isFront: _isFront,
                      selectedMuscle: widget.selectedMuscle,
                      primaryMuscles: widget.primaryMuscles,
                      secondaryMuscles: widget.secondaryMuscles,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Legend
            Wrap(
              spacing: 12,
              runSpacing: 4,
              alignment: WrapAlignment.center,
              children: [
                _LegendDot(color: const Color(0xFFFF6A3D), label: widget.primaryMuscles.isNotEmpty ? 'Primary Target' : 'Selected'),
                if (widget.secondaryMuscles.isNotEmpty)
                  _LegendDot(color: const Color(0xFFC2522E), label: 'Secondary'),
                _LegendDot(color: const Color(0xFF2A2D3A), label: 'Unselected'),
              ],
            ),
            if (widget.onMuscleSelected != null && !widget.compact) ...[
              const SizedBox(height: 12),
              // Interactive muscle selector chips
              Wrap(
                spacing: 6,
                runSpacing: 6,
                alignment: WrapAlignment.center,
                children: [
                  for (final m in Muscle.values)
                    ChoiceChip(
                      label: Text(m.label, style: const TextStyle(fontSize: 11)),
                      selected: widget.selectedMuscle == m,
                      onSelected: (selected) {
                        widget.onMuscleSelected!(selected ? m : null);
                      },
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 4),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _BodyAnatomyPainter extends CustomPainter {
  _BodyAnatomyPainter({
    required this.isFront,
    this.selectedMuscle,
    required this.primaryMuscles,
    required this.secondaryMuscles,
  });

  final bool isFront;
  final Muscle? selectedMuscle;
  final List<Muscle> primaryMuscles;
  final List<Muscle> secondaryMuscles;

  Color _getMuscleColor(Muscle muscle) {
    if (selectedMuscle == muscle || primaryMuscles.contains(muscle)) {
      return const Color(0xFFFF6A3D); // Titan Orange
    }
    if (secondaryMuscles.contains(muscle)) {
      return const Color(0xFFC2522E); // Secondary supporting
    }
    return const Color(0xFF2A2D3A); // Unselected dark neutral
  }

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final outlinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = const Color(0xFF3E4356)
      ..strokeWidth = 1.5;

    final w = size.width;
    final h = size.height;
    final cx = w / 2;

    // Body silhouette backdrop
    final bodyPaint = Paint()..style = PaintingStyle.fill..color = const Color(0xFF16181F);
    final bodyRect = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, h / 2), width: w * 0.85, height: h * 0.95), const Radius.circular(20));
    canvas.drawRRect(bodyRect, bodyPaint);
    canvas.drawRRect(bodyRect, outlinePaint);

    if (isFront) {
      // Front View
      paint.color = _getMuscleColor(Muscle.shoulders);
      final lShoulder = Path()..addOval(Rect.fromCenter(center: Offset(cx - w * 0.28, h * 0.22), width: w * 0.18, height: h * 0.12));
      final rShoulder = Path()..addOval(Rect.fromCenter(center: Offset(cx + w * 0.28, h * 0.22), width: w * 0.18, height: h * 0.12));
      canvas.drawPath(lShoulder, paint); canvas.drawPath(lShoulder, outlinePaint);
      canvas.drawPath(rShoulder, paint); canvas.drawPath(rShoulder, outlinePaint);

      paint.color = _getMuscleColor(Muscle.chest);
      final chest = Path()..addRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, h * 0.28), width: w * 0.38, height: h * 0.14), const Radius.circular(8)));
      canvas.drawPath(chest, paint); canvas.drawPath(chest, outlinePaint);

      paint.color = _getMuscleColor(Muscle.biceps);
      final lBicep = Path()..addOval(Rect.fromCenter(center: Offset(cx - w * 0.35, h * 0.36), width: w * 0.12, height: h * 0.14));
      final rBicep = Path()..addOval(Rect.fromCenter(center: Offset(cx + w * 0.35, h * 0.36), width: w * 0.12, height: h * 0.14));
      canvas.drawPath(lBicep, paint); canvas.drawPath(lBicep, outlinePaint);
      canvas.drawPath(rBicep, paint); canvas.drawPath(rBicep, outlinePaint);

      paint.color = _getMuscleColor(Muscle.forearms);
      final lForearm = Path()..addOval(Rect.fromCenter(center: Offset(cx - w * 0.37, h * 0.52), width: w * 0.1, height: h * 0.16));
      final rForearm = Path()..addOval(Rect.fromCenter(center: Offset(cx + w * 0.37, h * 0.52), width: w * 0.1, height: h * 0.16));
      canvas.drawPath(lForearm, paint); canvas.drawPath(lForearm, outlinePaint);
      canvas.drawPath(rForearm, paint); canvas.drawPath(rForearm, outlinePaint);

      paint.color = _getMuscleColor(Muscle.abs);
      final abs = Path()..addRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, h * 0.43), width: w * 0.24, height: h * 0.2), const Radius.circular(6)));
      canvas.drawPath(abs, paint); canvas.drawPath(abs, outlinePaint);

      paint.color = _getMuscleColor(Muscle.obliques);
      final lOblique = Path()..addOval(Rect.fromCenter(center: Offset(cx - w * 0.16, h * 0.44), width: w * 0.1, height: h * 0.16));
      final rOblique = Path()..addOval(Rect.fromCenter(center: Offset(cx + w * 0.16, h * 0.44), width: w * 0.1, height: h * 0.16));
      canvas.drawPath(lOblique, paint); canvas.drawPath(lOblique, outlinePaint);
      canvas.drawPath(rOblique, paint); canvas.drawPath(rOblique, outlinePaint);

      paint.color = _getMuscleColor(Muscle.quads);
      final lQuad = Path()..addRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx - w * 0.15, h * 0.68), width: w * 0.18, height: h * 0.24), const Radius.circular(10)));
      final rQuad = Path()..addRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx + w * 0.15, h * 0.68), width: w * 0.18, height: h * 0.24), const Radius.circular(10)));
      canvas.drawPath(lQuad, paint); canvas.drawPath(lQuad, outlinePaint);
      canvas.drawPath(rQuad, paint); canvas.drawPath(rQuad, outlinePaint);

      paint.color = _getMuscleColor(Muscle.calves);
      final lCalf = Path()..addOval(Rect.fromCenter(center: Offset(cx - w * 0.15, h * 0.88), width: w * 0.12, height: h * 0.14));
      final rCalf = Path()..addOval(Rect.fromCenter(center: Offset(cx + w * 0.15, h * 0.88), width: w * 0.12, height: h * 0.14));
      canvas.drawPath(lCalf, paint); canvas.drawPath(lCalf, outlinePaint);
      canvas.drawPath(rCalf, paint); canvas.drawPath(rCalf, outlinePaint);

    } else {
      // Back View
      paint.color = _getMuscleColor(Muscle.traps);
      final traps = Path()..addOval(Rect.fromCenter(center: Offset(cx, h * 0.22), width: w * 0.32, height: h * 0.12));
      canvas.drawPath(traps, paint); canvas.drawPath(traps, outlinePaint);

      paint.color = _getMuscleColor(Muscle.back);
      final back = Path()..addRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, h * 0.35), width: w * 0.38, height: h * 0.2), const Radius.circular(10)));
      canvas.drawPath(back, paint); canvas.drawPath(back, outlinePaint);

      paint.color = _getMuscleColor(Muscle.triceps);
      final lTricep = Path()..addOval(Rect.fromCenter(center: Offset(cx - w * 0.35, h * 0.36), width: w * 0.12, height: h * 0.14));
      final rTricep = Path()..addOval(Rect.fromCenter(center: Offset(cx + w * 0.35, h * 0.36), width: w * 0.12, height: h * 0.14));
      canvas.drawPath(lTricep, paint); canvas.drawPath(lTricep, outlinePaint);
      canvas.drawPath(rTricep, paint); canvas.drawPath(rTricep, outlinePaint);

      paint.color = _getMuscleColor(Muscle.lowerBack);
      final lowerBack = Path()..addRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, h * 0.48), width: w * 0.22, height: h * 0.1), const Radius.circular(6)));
      canvas.drawPath(lowerBack, paint); canvas.drawPath(lowerBack, outlinePaint);

      paint.color = _getMuscleColor(Muscle.glutes);
      final glutes = Path()..addRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx, h * 0.59), width: w * 0.34, height: h * 0.14), const Radius.circular(10)));
      canvas.drawPath(glutes, paint); canvas.drawPath(glutes, outlinePaint);

      paint.color = _getMuscleColor(Muscle.hamstrings);
      final lHams = Path()..addRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx - w * 0.15, h * 0.74), width: w * 0.16, height: h * 0.18), const Radius.circular(8)));
      final rHams = Path()..addRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(cx + w * 0.15, h * 0.74), width: w * 0.16, height: h * 0.18), const Radius.circular(8)));
      canvas.drawPath(lHams, paint); canvas.drawPath(lHams, outlinePaint);
      canvas.drawPath(rHams, paint); canvas.drawPath(rHams, outlinePaint);

      paint.color = _getMuscleColor(Muscle.calves);
      final lCalfB = Path()..addOval(Rect.fromCenter(center: Offset(cx - w * 0.15, h * 0.88), width: w * 0.14, height: h * 0.16));
      final rCalfB = Path()..addOval(Rect.fromCenter(center: Offset(cx + w * 0.15, h * 0.88), width: w * 0.14, height: h * 0.16));
      canvas.drawPath(lCalfB, paint); canvas.drawPath(lCalfB, outlinePaint);
      canvas.drawPath(rCalfB, paint); canvas.drawPath(rCalfB, outlinePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _BodyAnatomyPainter oldDelegate) {
    return oldDelegate.isFront != isFront ||
        oldDelegate.selectedMuscle != selectedMuscle ||
        oldDelegate.primaryMuscles != primaryMuscles ||
        oldDelegate.secondaryMuscles != secondaryMuscles;
  }
}
