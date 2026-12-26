import 'package:material_ui/material_ui.dart';

/// Decorative topographic contour lines, the "Trilha" motif, with an optional
/// "you are here" dot. Drawn in a 460×360 box scaled to [size].
class DefaultContourLines extends StatelessWidget {
  /// Standard constructor.
  const DefaultContourLines({
    super.key,
    required this.lineColor,
    this.dotColor,
    this.intensity = 1,
    this.size = const Size(460, 360),
  });

  /// Color of the lines, faded from the outermost to the innermost.
  final Color lineColor;

  /// Color of the dot in the middle; null draws no dot.
  final Color? dotColor;

  /// Multiplies the lines' opacity: lower values make them subtler.
  final double intensity;

  /// Size the drawing is scaled to.
  final Size size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CustomPaint(
        size: size,
        painter: _ContourLinesPainter(
          lineColor: lineColor,
          dotColor: dotColor,
          intensity: intensity,
        ),
      ),
    );
  }
}

/// One closed contour: a start point, a relative cubic segment, then three
/// relative smooth segments (the first control point mirrors the previous
/// one), plus the line's opacity.
typedef _Contour = ({
  Offset start,
  List<double> curve,
  List<List<double>> smooth,
  double opacity,
});

class _ContourLinesPainter extends CustomPainter {
  const _ContourLinesPainter({
    required this.lineColor,
    required this.dotColor,
    required this.intensity,
  });

  final Color lineColor;
  final Color? dotColor;
  final double intensity;

  /// Nested contours in a 460×360 box, from the outermost to the innermost.
  static const List<_Contour> _contours = [
    (
      start: Offset(230, 40),
      curve: [80, -6, 160, 40, 170, 110],
      smooth: [
        [-50, 140, -140, 150],
        [-190, -30, -200, -110],
        [90, -144, 170, -150],
      ],
      opacity: 0.10,
    ),
    (
      start: Offset(232, 72),
      curve: [62, -4, 124, 32, 132, 86],
      smooth: [
        [-40, 108, -108, 116],
        [-140, -26, -148, -88],
        [62, -110, 124, -114],
      ],
      opacity: 0.14,
    ),
    (
      start: Offset(236, 104),
      curve: [44, -3, 88, 22, 94, 60],
      smooth: [
        [-28, 76, -76, 82],
        [-100, -18, -104, -62],
        [42, -77, 86, -80],
      ],
      opacity: 0.18,
    ),
    (
      start: Offset(240, 134),
      curve: [28, -2, 56, 14, 60, 38],
      smooth: [
        [-18, 48, -48, 52],
        [-62, -12, -66, -40],
        [26, -48, 54, -50],
      ],
      opacity: 0.24,
    ),
    (
      start: Offset(244, 160),
      curve: [14, -1, 28, 7, 30, 19],
      smooth: [
        [-9, 24, -24, 26],
        [-31, -6, -33, -20],
        [13, -24, 27, -25],
      ],
      opacity: 0.32,
    ),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 460, size.height / 360);

    final paint = Paint()
      ..style = .stroke
      ..strokeWidth = 1.2;

    for (final contour in _contours) {
      paint.color = lineColor.withValues(alpha: contour.opacity * intensity);
      canvas.drawPath(_buildPath(contour), paint);
    }

    final dotColor = this.dotColor;
    if (dotColor != null) {
      canvas.drawCircle(const Offset(250, 182), 5, Paint()..color = dotColor);
    }
  }

  Path _buildPath(_Contour contour) {
    final path = Path()..moveTo(contour.start.dx, contour.start.dy);
    final c = contour.curve;

    var current = contour.start;
    var lastControl = current + Offset(c[2], c[3]);
    final end = current + Offset(c[4], c[5]);
    path.cubicTo(
      current.dx + c[0],
      current.dy + c[1],
      lastControl.dx,
      lastControl.dy,
      end.dx,
      end.dy,
    );
    current = end;

    for (final s in contour.smooth) {
      final mirrored = current * 2 - lastControl;
      final control = current + Offset(s[0], s[1]);
      final next = current + Offset(s[2], s[3]);
      path.cubicTo(
        mirrored.dx,
        mirrored.dy,
        control.dx,
        control.dy,
        next.dx,
        next.dy,
      );
      lastControl = control;
      current = next;
    }

    return path..close();
  }

  @override
  bool shouldRepaint(_ContourLinesPainter oldDelegate) {
    return oldDelegate.lineColor != lineColor ||
        oldDelegate.dotColor != dotColor ||
        oldDelegate.intensity != intensity;
  }
}
