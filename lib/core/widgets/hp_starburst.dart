import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';

/// Four-point muted-gold starburst accent used in Stitch brand headers.
class HpStarburst extends StatelessWidget {
  const HpStarburst({
    super.key,
    this.size = 16,
    this.color = AppColors.mutedGold,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _StarburstPainter(color: color),
      ),
    );
  }
}

class _StarburstPainter extends CustomPainter {
  const _StarburstPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final sx = size.width / 24;
    final sy = size.height / 24;

    final path = Path()
      ..moveTo(12 * sx, 2 * sy)
      ..lineTo(13.8 * sx, 8.2 * sy)
      ..lineTo(20 * sx, 10 * sy)
      ..lineTo(13.8 * sx, 11.8 * sy)
      ..lineTo(12 * sx, 18 * sy)
      ..lineTo(10.2 * sx, 11.8 * sy)
      ..lineTo(4 * sx, 10 * sy)
      ..lineTo(10.2 * sx, 8.2 * sy)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _StarburstPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Bespoke concentric arch crest and interlocking HP monogram from `SplashScreen.html`.
class HpCrestMonogram extends StatelessWidget {
  const HpCrestMonogram({
    super.key,
    this.width = 112,
    this.height = 128,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(999),
          topRight: Radius.circular(999),
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        border: Border.all(color: AppColors.mutedGold, width: 1),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(999),
            topRight: Radius.circular(999),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
          border: Border.all(color: colorScheme.outlineVariant, width: 1),
        ),
        alignment: Alignment.center,
        child: SizedBox(
          width: width * 0.57,
          height: height * 0.625,
          child: CustomPaint(
            painter: _HpCrestPainter(
              monogramColor: colorScheme.primary,
              goldColor: AppColors.mutedGold,
              roseDotColor: AppColors.dustyRose,
            ),
          ),
        ),
      ),
    );
  }
}

class _HpCrestPainter extends CustomPainter {
  const _HpCrestPainter({
    required this.monogramColor,
    required this.goldColor,
    required this.roseDotColor,
  });

  final Color monogramColor;
  final Color goldColor;
  final Color roseDotColor;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 72;
    final sy = size.height / 88;

    // Four-point editorial starburst
    final starPaint = Paint()
      ..color = goldColor
      ..style = PaintingStyle.fill;
    final starPath = Path()
      ..moveTo(36 * sx, 10 * sy)
      ..lineTo(37.6 * sx, 16.4 * sy)
      ..lineTo(44 * sx, 18 * sy)
      ..lineTo(37.6 * sx, 19.6 * sy)
      ..lineTo(36 * sx, 26 * sy)
      ..lineTo(34.4 * sx, 19.6 * sy)
      ..lineTo(28 * sx, 18 * sy)
      ..lineTo(34.4 * sx, 16.4 * sy)
      ..close();
    canvas.drawPath(starPath, starPaint);

    // Delicate horizontal hairlines flanking starburst
    final hairlinePaint = Paint()
      ..color = goldColor.withValues(alpha: 0.7)
      ..strokeWidth = 0.9 * sx
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(16 * sx, 18 * sy),
      Offset(24 * sx, 18 * sy),
      hairlinePaint,
    );
    canvas.drawLine(
      Offset(48 * sx, 18 * sy),
      Offset(56 * sx, 18 * sy),
      hairlinePaint,
    );

    // Interlocking editorial HP monogram strokes
    final strokeMain = Paint()
      ..color = monogramColor
      ..strokeWidth = 1.6 * sx
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final strokeSerif = Paint()
      ..color = monogramColor
      ..strokeWidth = 1.1 * sx
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // H stems and crossbar
    canvas.drawLine(
      Offset(21 * sx, 36 * sy),
      Offset(21 * sx, 64 * sy),
      strokeMain,
    );
    canvas.drawLine(
      Offset(21 * sx, 50 * sy),
      Offset(35 * sx, 50 * sy),
      strokeMain,
    );
    canvas.drawLine(
      Offset(35 * sx, 36 * sy),
      Offset(35 * sx, 64 * sy),
      strokeMain,
    );

    // H serifs
    canvas.drawLine(
      Offset(18.5 * sx, 36 * sy),
      Offset(23.5 * sx, 36 * sy),
      strokeSerif,
    );
    canvas.drawLine(
      Offset(32.5 * sx, 36 * sy),
      Offset(37.5 * sx, 36 * sy),
      strokeSerif,
    );
    canvas.drawLine(
      Offset(18.5 * sx, 64 * sy),
      Offset(23.5 * sx, 64 * sy),
      strokeSerif,
    );
    canvas.drawLine(
      Offset(32.5 * sx, 64 * sy),
      Offset(37.5 * sx, 64 * sy),
      strokeSerif,
    );

    // P stem and bowl
    canvas.drawLine(
      Offset(40 * sx, 36 * sy),
      Offset(40 * sx, 64 * sy),
      strokeMain,
    );
    final pBowl = Path()
      ..moveTo(40 * sx, 36 * sy)
      ..lineTo(46.5 * sx, 36 * sy)
      ..arcToPoint(
        Offset(46.5 * sx, 51 * sy),
        radius: Radius.elliptical(7.5 * sx, 7.5 * sy),
      )
      ..lineTo(40 * sx, 51 * sy);
    canvas.drawPath(pBowl, strokeMain);

    // P serifs
    canvas.drawLine(
      Offset(37.5 * sx, 36 * sy),
      Offset(42.5 * sx, 36 * sy),
      strokeSerif,
    );
    canvas.drawLine(
      Offset(37.5 * sx, 64 * sy),
      Offset(42.5 * sx, 64 * sy),
      strokeSerif,
    );

    // Subtle dusty rose accent dot
    final dotPaint = Paint()
      ..color = roseDotColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(36 * sx, 74 * sy), 2 * sx, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _HpCrestPainter oldDelegate) =>
      oldDelegate.monogramColor != monogramColor ||
      oldDelegate.goldColor != goldColor ||
      oldDelegate.roseDotColor != roseDotColor;
}
