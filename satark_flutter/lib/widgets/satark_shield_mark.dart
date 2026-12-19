import 'package:flutter/material.dart';

import '../core/theme/satark_tokens.dart';

/// Minimal geometric shield mark matching the Satark pitch deck.
class SatarkShieldMark extends StatelessWidget {
  const SatarkShieldMark({
    super.key,
    this.size = 28,
    this.checkColor = SatarkTokens.emerald,
  });

  final double size;
  final Color checkColor;

  @override
  Widget build(BuildContext context) {
    final strokeColor = Theme.of(context).colorScheme.onSurface;
    return Semantics(
      label: 'Satark shield emblem',
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _ShieldPainter(
            strokeColor: strokeColor,
            checkColor: checkColor,
          ),
        ),
      ),
    );
  }
}

class _ShieldPainter extends CustomPainter {
  const _ShieldPainter({
    required this.strokeColor,
    required this.checkColor,
  });

  final Color strokeColor;
  final Color checkColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w * 0.50, h * 0.08)
      ..lineTo(w * 0.85, h * 0.21)
      ..lineTo(w * 0.82, h * 0.52)
      ..quadraticBezierTo(w * 0.77, h * 0.76, w * 0.50, h * 0.92)
      ..quadraticBezierTo(w * 0.23, h * 0.76, w * 0.18, h * 0.52)
      ..lineTo(w * 0.15, h * 0.21)
      ..close();

    final stroke = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.075
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(path, stroke);

    final check = Path()
      ..moveTo(w * 0.35, h * 0.51)
      ..lineTo(w * 0.46, h * 0.62)
      ..lineTo(w * 0.66, h * 0.39);

    final checkPaint = Paint()
      ..color = checkColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.085
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(check, checkPaint);
  }

  @override
  bool shouldRepaint(covariant _ShieldPainter oldDelegate) {
    return oldDelegate.strokeColor != strokeColor ||
        oldDelegate.checkColor != checkColor;
  }
}
