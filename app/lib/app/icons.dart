import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// Icon kit for the AstroSage-style screens: round coloured tiles with a
/// label underneath, plus two drawn glyphs (a kundli and a "KP" badge).

/// Tile colours for the current look.
({Color fill, Color fillDeep, Color glyph, Color label, Color ring}) tileColors(
  BuildContext context,
) {
  final look = context.look;
  final scheme = Theme.of(context).colorScheme;
  return look.saffron
      ? (
          fill: const Color(0xFFFBD787),
          fillDeep: const Color(0xFFEFA93F),
          glyph: const Color(0xFF8E1C17),
          label: const Color(0xFF3B2412),
          ring: const Color(0xFFB3261E),
        )
      : (
          fill: const Color(0xFF2E2716),
          fillDeep: const Color(0xFF1E1A10),
          glyph: const Color(0xFFF2C230),
          label: scheme.onSurface,
          ring: const Color(0xFFF2C230),
        );
}

/// A round icon tile with a label, e.g. "Dasha" under an hourglass.
class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.glyph,
    required this.label,
    this.onTap,
    this.selected = false,
    this.size = 54,
    this.width = 84,
  });

  /// What is drawn inside the circle (usually [Glyph]).
  final Widget glyph;
  final String label;
  final VoidCallback? onTap;
  final bool selected;
  final double size;
  final double width;

  @override
  Widget build(BuildContext context) {
    final c = tileColors(context);
    return SizedBox(
      width: width,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: const Alignment(-0.3, -0.4),
                    radius: 0.9,
                    colors: selected ? [c.ring, c.ring] : [c.fill, c.fillDeep],
                  ),
                  border: Border.all(
                    color: selected ? c.ring : c.fillDeep,
                    width: selected ? 2.5 : 1,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x33000000),
                      blurRadius: 3,
                      offset: Offset(0, 1.5),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: IconTheme(
                  data: IconThemeData(
                    color: selected
                        ? (context.look.saffron ? Colors.white : Colors.black)
                        : c.glyph,
                    size: size * 0.52,
                  ),
                  child: glyph,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: c.label,
                  fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                  height: 1.15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A Material icon or one of the drawn glyphs, sized and coloured by the
/// surrounding [IconTheme].
sealed class Glyph extends StatelessWidget {
  const Glyph({super.key});
  const factory Glyph.icon(IconData icon) = _IconGlyph;
  const factory Glyph.kundli() = _KundliGlyph;
  const factory Glyph.text(String text) = _TextGlyph;
}

class _IconGlyph extends Glyph {
  const _IconGlyph(this.icon);
  final IconData icon;
  @override
  Widget build(BuildContext context) => Icon(icon);
}

class _TextGlyph extends Glyph {
  const _TextGlyph(this.text);
  final String text;
  @override
  Widget build(BuildContext context) {
    final t = IconTheme.of(context);
    final s = t.size ?? 24;
    return Container(
      width: s * 1.05,
      height: s * 0.85,
      decoration: BoxDecoration(
        border: Border.all(color: t.color!, width: s * 0.08),
        borderRadius: BorderRadius.circular(s * 0.12),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          color: t.color,
          fontSize: s * 0.42,
          fontWeight: FontWeight.w900,
          height: 1,
        ),
      ),
    );
  }
}

/// North Indian kundli outline: square, diagonals and the inner diamond.
class _KundliGlyph extends Glyph {
  const _KundliGlyph();
  @override
  Widget build(BuildContext context) {
    final t = IconTheme.of(context);
    final s = t.size ?? 24;
    return CustomPaint(size: Size.square(s), painter: _KundliPainter(t.color!));
  }
}

class _KundliPainter extends CustomPainter {
  _KundliPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.075
      ..strokeJoin = StrokeJoin.round;
    final r = Rect.fromLTWH(w * 0.06, w * 0.06, w * 0.88, w * 0.88);
    canvas.drawRect(r, p);
    canvas.drawLine(r.topLeft, r.bottomRight, p);
    canvas.drawLine(r.topRight, r.bottomLeft, p);
    final path = Path()
      ..moveTo(r.center.dx, r.top)
      ..lineTo(r.right, r.center.dy)
      ..lineTo(r.center.dx, r.bottom)
      ..lineTo(r.left, r.center.dy)
      ..close();
    canvas.drawPath(path, p);
    canvas.drawCircle(
      Offset(r.center.dx, r.top + r.height * 0.25),
      w * 0.07,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_KundliPainter old) => old.color != color;
}

/// The chart screen's sections in tab order, with their glyphs.
enum ChartSection {
  kundli,
  planets,
  dasha,
  transit,
  varshphal,
  vargas,
  strength,
  kp,
  yogas,
  bhava,
  details,
  friendship,
  karakas;

  Glyph get glyph => switch (this) {
    kundli => const Glyph.kundli(),
    planets => const Glyph.icon(Icons.wb_sunny_outlined),
    dasha => const Glyph.icon(Icons.hourglass_bottom),
    transit => const Glyph.icon(Icons.autorenew),
    varshphal => const Glyph.icon(Icons.event_repeat),
    vargas => const Glyph.icon(Icons.apps),
    strength => const Glyph.icon(Icons.fitness_center),
    kp => const Glyph.text('KP'),
    yogas => const Glyph.icon(Icons.auto_awesome),
    bhava => const Glyph.icon(Icons.home_outlined),
    details => const Glyph.icon(Icons.info_outline),
    friendship => const Glyph.icon(Icons.handshake_outlined),
    karakas => const Glyph.icon(Icons.stars_outlined),
  };
}
