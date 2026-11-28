import 'package:material_ui/material_ui.dart';

import '../../../app/icons.dart';
import '../../../l10n/l10n.dart';

/// Name of a chart-screen section (the tab label).
String sectionLabel(BuildContext context, ChartSection s) {
  final l10n = context.l10n;
  return switch (s) {
    ChartSection.kundli => l10n.tabChart,
    ChartSection.planets => l10n.tabPlanets,
    ChartSection.dasha => l10n.tabDasha,
    ChartSection.transit => l10n.tabTransit,
    ChartSection.varshphal => l10n.tabVarshphal,
    ChartSection.vargas => l10n.tabVargas,
    ChartSection.strength => l10n.tabStrength,
    ChartSection.kp => l10n.tabKp,
    ChartSection.yogas => l10n.tabYogas,
    ChartSection.bhava => l10n.tabBhava,
    ChartSection.details => l10n.tabDetails,
    ChartSection.friendship => l10n.tabFriendship,
    ChartSection.karakas => l10n.tabKarakas,
  };
}

/// Icon grid of the other sections, shown under the kundli: tapping one
/// switches to its tab (AstroSage's buttons under the chart).
class SectionGrid extends StatelessWidget {
  const SectionGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = DefaultTabController.maybeOf(context);
    return LayoutBuilder(
      builder: (context, box) {
        final perRow = (box.maxWidth / 84).floor().clamp(3, 6);
        final w = box.maxWidth / perRow;
        return Wrap(
          children: [
            for (final s in ChartSection.values.skip(1))
              IconTile(
                glyph: s.glyph,
                label: sectionLabel(context, s),
                width: w,
                size: 50,
                onTap: () => tabs?.animateTo(s.index),
              ),
          ],
        );
      },
    );
  }
}
