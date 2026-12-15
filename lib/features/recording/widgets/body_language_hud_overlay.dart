import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../services/vision/body_language_analyzer.dart';

class BodyLanguageHudOverlay extends StatelessWidget {
  final BodyLanguageLiveFeedback feedback;
  final bool isFrontCamera;

  const BodyLanguageHudOverlay({
    super.key,
    required this.feedback,
    this.isFrontCamera = true,
  });

  @override
  Widget build(BuildContext context) {
    final detected = feedback.personDetected;

    return Stack(
      children: [
        // 1. Custom Painter for Dynamic Torso Strike Zone & Hand Points
        CustomPaint(
          size: Size.infinite,
          painter: _StrikeZonePainter(
            feedback: feedback,
            isFrontCamera: isFrontCamera,
          ),
        ),

        // 2. Top 4-Dimension Metric Badges (inside Zone 2 top)
        Positioned(
          top: 10,
          left: 10,
          right: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.68),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.18),
                width: 1.2,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildDimensionChip(
                  icon: Icons.accessibility_new_rounded,
                  label: 'Postur',
                  value: !detected
                      ? 'Mendeteksi'
                      : (feedback.isPostureOpen ? 'Bagus' : 'Perbaiki'),
                  detected: detected,
                  isGood: feedback.isPostureOpen,
                ),
                _buildDivider(),
                _buildDimensionChip(
                  icon: Icons.pan_tool_alt_rounded,
                  label: 'Strike Zone',
                  value: !detected
                      ? 'Mendeteksi'
                      : '${feedback.currentStrikeZoneRatio.toInt()}%',
                  detected: detected,
                  isGood: feedback.inStrikeZone &&
                      feedback.currentStrikeZoneRatio > 0,
                ),
                _buildDivider(),
                _buildDimensionChip(
                  icon: Icons.anchor_rounded,
                  label: 'Kuda-kuda',
                  value: !detected
                      ? 'Mendeteksi'
                      : (feedback.isAnchored ? 'Bagus' : 'Pacing'),
                  detected: detected,
                  isGood: feedback.isAnchored,
                ),
                _buildDivider(),
                _buildDimensionChip(
                  icon: Icons.face_retouching_natural_rounded,
                  label: 'Orientasi',
                  value: !detected
                      ? 'Mendeteksi'
                      : (feedback.hasEyeContact ? 'Bagus' : 'Menunduk'),
                  detected: detected,
                  isGood: feedback.hasEyeContact,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDimensionChip({
    required IconData icon,
    required String label,
    required String value,
    required bool detected,
    required bool isGood,
  }) {
    final Color statusColor = !detected
        ? Colors.white70
        : (isGood ? AppColors.greenLight : AppColors.yellow);

    return Flexible(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 13, color: statusColor),
              const SizedBox(width: 3),
              Flexible(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.72),
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 22,
      width: 1,
      color: Colors.white.withValues(alpha: 0.18),
    );
  }
}

class _StrikeZonePainter extends CustomPainter {
  final BodyLanguageLiveFeedback feedback;
  final bool isFrontCamera;

  _StrikeZonePainter({
    required this.feedback,
    required this.isFrontCamera,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width == 0 || size.height == 0) return;

    // Only draw Strike Zone when person & torso landmarks are detected
    if (!feedback.personDetected || feedback.strikeZoneNormalized == null) {
      return;
    }

    final norm = feedback.strikeZoneNormalized!;
    // Mirror X if front camera
    double left = (isFrontCamera ? (1.0 - norm.right) : norm.left) * size.width;
    double right = (isFrontCamera ? (1.0 - norm.left) : norm.right) * size.width;
    // Ensure Strike Zone never covers face/head (minimum top at 42% of preview height)
    double top = (norm.top * size.height).clamp(size.height * 0.42, size.height * 0.80);
    double bottom = (norm.bottom * size.height).clamp(top + 60, size.height * 0.95);

    left = left.clamp(16.0, size.width - 80.0);
    right = right.clamp(left + 60.0, size.width - 16.0);

    final strikeRect = RRect.fromRectAndRadius(
      Rect.fromLTRB(left, top, right, bottom),
      const Radius.circular(18),
    );

    final isGood = feedback.inStrikeZone && feedback.currentStrikeZoneRatio > 0;
    final zoneColor = isGood ? AppColors.green : AppColors.yellow;

    final fillPaint = Paint()
      ..color = zoneColor.withValues(alpha: isGood ? 0.10 : 0.05)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(strikeRect, fillPaint);

    final borderPaint = Paint()
      ..color = zoneColor.withValues(alpha: 0.70)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    _drawDashedRRect(canvas, strikeRect, borderPaint);

    final textSpan = TextSpan(
      text: isGood ? '✓ STRIKE ZONE' : 'AREA GESTUR TANGAN',
      style: TextStyle(
        color: zoneColor,
        fontSize: 10,
        fontWeight: FontWeight.w900,
        letterSpacing: 0.6,
      ),
    );
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset(left + 10, top + 8));

    // Render Hand Points
    final handPaint = Paint()
      ..color = isGood ? AppColors.green : AppColors.orange
      ..style = PaintingStyle.fill;

    final handBorder = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    if (feedback.leftWristNormalized != null) {
      final point = _mapPoint(feedback.leftWristNormalized!, size);
      canvas.drawCircle(point, 8, handPaint);
      canvas.drawCircle(point, 8, handBorder);
    }

    if (feedback.rightWristNormalized != null) {
      final point = _mapPoint(feedback.rightWristNormalized!, size);
      canvas.drawCircle(point, 8, handPaint);
      canvas.drawCircle(point, 8, handBorder);
    }
  }

  Offset _mapPoint(Offset normalized, Size size) {
    double x = normalized.dx * size.width;
    double y = normalized.dy * size.height;
    if (isFrontCamera) {
      x = size.width - x;
    }
    return Offset(x, y);
  }

  void _drawDashedRRect(Canvas canvas, RRect rrect, Paint paint) {
    final path = Path()..addRRect(rrect);
    final pathMetrics = path.computeMetrics();

    for (final metric in pathMetrics) {
      double distance = 0.0;
      const dashWidth = 7.0;
      const dashSpace = 5.0;

      while (distance < metric.length) {
        final len = (distance + dashWidth < metric.length)
            ? dashWidth
            : metric.length - distance;
        final extract = metric.extractPath(distance, distance + len);
        canvas.drawPath(extract, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _StrikeZonePainter oldDelegate) {
    return oldDelegate.feedback != feedback;
  }
}
