import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool showWordmark;

  const AppLogo({super.key, this.size = 84, this.showWordmark = true});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size * 0.28),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [colorScheme.primary, const Color(0xFF1B5E20)],
            ),
          ),
          padding: EdgeInsets.all(size * 0.22),
          child: CustomPaint(painter: _LogoMarkPainter(color: Colors.white)),
        ),
        if (showWordmark) ...[
          SizedBox(height: size * 0.19),
          Text.rich(
            TextSpan(
              style: TextStyle(
                fontSize: size * 0.26,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.2,
                color: const Color(0xFF1B2B1E),
              ),
              children: [
                const TextSpan(text: 'Router'),
                TextSpan(
                  text: 'C',
                  style: TextStyle(color: colorScheme.primary),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Draws a broadcast-style mark: two signal arcs fanning out above a
/// filled node dot, evoking a router sending a signal.
class _LogoMarkPainter extends CustomPainter {
  final Color color;

  const _LogoMarkPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.92);
    final dotRadius = size.shortestSide * 0.15;

    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, dotRadius, dotPaint);

    final arcPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = size.shortestSide * 0.13;

    // Arcs are centered on straight-up (-pi/2) so they fan symmetrically
    // above the node dot, like a router broadcasting a signal.
    const sweep = 1.2;
    const startAngle = -1.5708 - sweep / 2;
    for (final radiusFactor in [0.55, 0.95]) {
      final radius = size.shortestSide * radiusFactor;
      final rect = Rect.fromCircle(center: center, radius: radius);
      canvas.drawArc(rect, startAngle, sweep, false, arcPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _LogoMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}
