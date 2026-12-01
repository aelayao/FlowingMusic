import 'package:material_ui/material_ui.dart';

class FondoClaroPastel extends StatelessWidget {
  final int variante;
  const FondoClaroPastel({super.key, this.variante = 0});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _HalftonePastelPainter(variante: variante),
      child: const SizedBox.expand(),
    );
  }
}

class _HalftonePastelPainter extends CustomPainter {
  final int variante;
  _HalftonePastelPainter({required this.variante});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final List<Color> baseColors;
    final Offset c1, c2;
    final Color d1, d2;

    if (variante == 1) {
      baseColors = const [Color(0xFFEAF5FC), Color(0xFFF6F8FD), Color(0xFFF8D0E4)];
      c1 = Offset(size.width * 0.08, size.height * 0.34);
      c2 = Offset(size.width * 0.88, size.height * 0.74);
      d1 = const Color(0xFFFFFFFF);
      d2 = const Color(0xFFF7C9DC);
    } else if (variante == 2) {
      baseColors = const [Color(0xFFF9B8DF), Color(0xFFF4E6F6), Color(0xFFFBF8F5)];
      c1 = Offset(size.width * 0.88, size.height * 0.38);
      c2 = Offset(size.width * 0.84, size.height * 0.78);
      d1 = const Color(0xFFE6D6F5);
      d2 = const Color(0xFFF7C9DC);
    } else {
      baseColors = const [Color(0xFFEAF5FC), Color(0xFFFAF8F6), Color(0xFFF7CCE2)];
      c1 = Offset(size.width * 0.90, size.height * 0.34);
      c2 = Offset(size.width * 0.14, size.height * 0.75);
      d1 = const Color(0xFFFFFFFF);
      d2 = const Color(0xFFF7C9DC);
    }

    canvas.drawRect(
      rect,
      Paint()..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: baseColors,
      ).createShader(rect),
    );
    _puntos(canvas, center: c1, maxR: size.width * 0.68, color: d1);
    _puntos(canvas, center: c2, maxR: size.width * 0.74, color: d2);
  }

  void _puntos(Canvas canvas, {required Offset center, required double maxR, required Color color}) {
    const step = 12.0;
    final n = (maxR / step).ceil() + 1;
    for (int gx = -n; gx <= n; gx++) {
      for (int gy = -n; gy <= n; gy++) {
        final p = Offset(center.dx + gx * step + (gy.isOdd ? step * 0.5 : 0), center.dy + gy * step);
        final dist = (p - center).distance;
        if (dist <= maxR) {
          final t = (1.0 - dist / maxR).clamp(0.0, 1.0);
          final s = t * t;
          canvas.drawCircle(p, 0.85 + s * 3.0, Paint()..color = color.withOpacity(0.03 + s * 0.20));
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _HalftonePastelPainter old) => old.variante != variante;
}