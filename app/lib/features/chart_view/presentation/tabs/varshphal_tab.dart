import 'package:jyotish_core/jyotish_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme.dart';
import '../../../../l10n/l10n.dart';
import '../../../settings/settings.dart';
import '../../domain/chart_plate.dart';
import '../chart_painter.dart';
import 'dasha_tab.dart' show dateOfJd, jdOf;
import 'table_widgets.dart';

/// Varshphal: the Tajik annual chart for one year of life, with Muntha,
/// the five office-holders and the Mudda dasha.
class VarshphalTab extends StatefulWidget {
  const VarshphalTab({
    super.key,
    required this.analysis,
    required this.settings,
    required this.ephemeris,
  });
  final ChartAnalysis analysis;
  final AppSettings settings;
  final Ephemeris ephemeris;

  @override
  State<VarshphalTab> createState() => _VarshphalTabState();
}

class _VarshphalTabState extends State<VarshphalTab>
    with AutomaticKeepAliveClientMixin {
  int? _age;
  final _open = <int>{};
  (int, Varshphal)? _cache;

  @override
  bool get wantKeepAlive => true;

  RasiChart get _birth => widget.analysis.chart;

  /// Completed years today (the varsha now running).
  int _currentAge() {
    final now = jdOf(DateTime.now().toUtc());
    var age = ((now - _birth.jdUt) / 365.256363).floor().clamp(0, 120);
    // Near the birthday the estimate can be a year off; check the return.
    final v = Varshphal.of(widget.ephemeris, _birth, age);
    if (now < v.jdUt && age > 0) age--;
    if (now >= v.nextJdUt) age++;
    return age;
  }

  @override
  void didUpdateWidget(VarshphalTab old) {
    super.didUpdateWidget(old);
    if (old.analysis != widget.analysis) {
      _age = null;
      _cache = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = context.l10n;
    final t = context.terms;
    final theme = Theme.of(context);
    final age = _age ??= _currentAge();
    if (_cache?.$1 != age) {
      _cache = (age, Varshphal.of(widget.ephemeris, _birth, age));
      _open.clear();
    }
    final v = _cache!.$2;
    final offset = _birth.birth.utcOffsetHours;
    String dt(double jd) {
      final d = dateOfJd(jd, offset);
      String two(int n) => n.toString().padLeft(2, '0');
      return '${two(d.day)}/${two(d.month)}/${d.year} '
          '${two(d.hour)}:${two(d.minute)}:${two(d.second)}';
    }

    String date(double jd) {
      final d = dateOfJd(jd, offset);
      return '${d.day.toString().padLeft(2, '0')}/'
          '${d.month.toString().padLeft(2, '0')}/${d.year}';
    }

    final start = dateOfJd(v.jdUt, offset);
    final analysis = ChartAnalysis.of(v.chart, widget.ephemeris);
    final plate = buildPlate(
      analysis,
      PlateKind.lagna,
      outer: widget.settings.showOuterPlanets,
    );
    final mono = tabular(theme.textTheme.bodyMedium!);
    final now = jdOf(DateTime.now().toUtc());

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: age > 0 ? () => setState(() => _age = age - 1) : null,
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Text(
                l10n.varshaYear('${start.year}', '${start.year + 1}', '$age'),
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium,
              ),
            ),
            IconButton(
              onPressed: age < 120 ? () => setState(() => _age = age + 1) : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        const SizedBox(height: 8),
        KeyValueCard(
          title: l10n.varshaPravesh,
          rows: [
            (l10n.varshaPravesh, '${dt(v.jdUt)}, ${t.weekday(start.weekday)}'),
            (l10n.dayOrNight, v.dayChart ? l10n.dayWord : l10n.nightWord),
            (l10n.varshaLagna, '${t.rashi(v.chart.lagna.rashi)} '
                '${Dms.of(v.chart.lagna.degreeInSign).degrees}'),
            (
              l10n.muntha,
              l10n.munthaValue(
                t.rashi(v.muntha),
                '${v.munthaHouse}',
                t.graha(v.muntha.lord),
              ),
            ),
          ],
        ),
        Text(l10n.varshaKundli, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        ChartWidget(
          plate: plate,
          style: widget.settings.chartStyle,
          title: l10n.varshaKundli,
        ),
        const SizedBox(height: 12),
        GridTable(
          header: [l10n.colPlanet, l10n.sign, l10n.colDegree, l10n.colNakshatra],
          rows: [
            for (final g in plateGrahas(outer: widget.settings.showOuterPlanets))
              () {
                final p = v.chart.grahas[g]!;
                return [
                  '${t.graha(g)}${p.isRetrograde && !g.isNode ? ' *' : ''}',
                  t.rashi(p.rashi),
                  Dms.of(p.degreeInSign).degrees,
                  '${t.nakshatra(Nakshatra.ofLongitude(p.longitude))} '
                      '${Nakshatra.padaOf(p.longitude)}',
                ];
              }(),
          ],
        ),
        const SizedBox(height: 12),
        KeyValueCard(
          title: l10n.panchadhikari,
          rows: [
            for (final e in v.offices.entries)
              (
                switch (e.key) {
                  VarshaOffice.munthesh => l10n.officeMunthesh,
                  VarshaOffice.janmaLagnesh => l10n.officeJanmaLagnesh,
                  VarshaOffice.varshaLagnesh => l10n.officeVarshaLagnesh,
                  VarshaOffice.triRashiPati => l10n.officeTriRashiPati,
                  VarshaOffice.dinaRatriPati => l10n.officeDinaRatriPati,
                },
                t.graha(e.value),
              ),
          ],
        ),
        Text(l10n.muddaDasha, style: theme.textTheme.titleSmall),
        const SizedBox(height: 4),
        Text(l10n.dashaTreeHint, style: theme.textTheme.bodySmall),
        const SizedBox(height: 4),
        for (final (i, p) in v.mudda.indexed) ...[
          _row(context, p, mono, now, date, i, isOpen: _open.contains(i)),
          if (_open.contains(i))
            for (final s in v.muddaSub(p))
              _row(context, s, mono, now, date, null),
        ],
        const SizedBox(height: 12),
        Text(l10n.varshphalNote, style: theme.textTheme.bodySmall),
      ],
    );
  }

  Widget _row(
    BuildContext context,
    DashaPeriod<Graha> p,
    TextStyle mono,
    double now,
    String Function(double) date,
    int? index, {
    bool isOpen = false,
  }) {
    final theme = Theme.of(context);
    final t = context.terms;
    final running = p.contains(now);
    final label = p.level == 1
        ? t.graha(p.lord)
        : '${t.grahaShort(p.parents.first)}/${t.graha(p.lord)}';
    return Material(
      color: running
          ? theme.colorScheme.primary.withValues(alpha: 0.12 + 0.05 * p.level)
          : Colors.transparent,
      child: InkWell(
        onTap: index == null
            ? null
            : () => setState(() => isOpen ? _open.remove(index) : _open.add(index)),
        child: Padding(
          padding: EdgeInsets.fromLTRB(4.0 + 18 * (p.level - 1), 8, 4, 8),
          child: Row(
            children: [
              SizedBox(
                width: 20,
                child: index == null
                    ? null
                    : Icon(isOpen ? Icons.expand_more : Icons.chevron_right, size: 18),
              ),
              Expanded(
                child: Text(
                  label,
                  style: mono.copyWith(
                    fontWeight: running ? FontWeight.bold : null,
                    color: running ? theme.colorScheme.primary : null,
                  ),
                ),
              ),
              Text('${date(p.start)} – ${date(p.end)}', style: mono),
            ],
          ),
        ),
      ),
    );
  }
}
