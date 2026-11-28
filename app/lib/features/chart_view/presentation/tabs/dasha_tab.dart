import 'package:jyotish_core/jyotish_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme.dart';
import '../../../../l10n/l10n.dart';
import '../../../settings/settings.dart';

/// Dasha systems in the tab: the three AstroSage has, then Ashtottari and
/// the conditional nakshatra dashas.
sealed class DashaKind {
  const DashaKind();
  static const vimshottari = _Fixed('vimshottari');
  static const yogini = _Fixed('yogini');
  static const chara = _Fixed('chara');
  static final List<DashaKind> all = [
    vimshottari,
    yogini,
    chara,
    for (final k in NakshatraDashaKind.values) _Nak(k),
  ];
}

class _Fixed extends DashaKind {
  const _Fixed(this.id);
  final String id;
}

class _Nak extends DashaKind {
  const _Nak(this.kind);
  final NakshatraDashaKind kind;
  @override
  bool operator ==(Object o) => o is _Nak && o.kind == kind;
  @override
  int get hashCode => kind.hashCode;
}

/// Dasha tab. The running chain (maha → prana) sits on top; below it either
/// the antardasha table (every mahadasha with all its antardashas, as
/// AstroSage and printed panchangs show them) or the tap-to-open tree.
class DashaTab extends StatefulWidget {
  const DashaTab({super.key, required this.analysis, required this.settings});
  final ChartAnalysis analysis;
  final AppSettings settings;

  @override
  State<DashaTab> createState() => _DashaTabState();
}

/// JD (UT) ↔ civil time helpers.
double jdOf(DateTime utc) => utc.millisecondsSinceEpoch / 86400000 + 2440587.5;
DateTime dateOfJd(double jd, double offsetHours) =>
    DateTime.fromMillisecondsSinceEpoch(
      ((jd - 2440587.5) * 86400000 + offsetHours * 3600000).round(),
      isUtc: true,
    );

/// Which view of the periods is shown (kept while the app runs).
bool _tableView = true;

class _DashaTabState extends State<DashaTab>
    with AutomaticKeepAliveClientMixin {
  DashaKind _kind = DashaKind.vimshottari;
  late double _focus = jdOf(DateTime.now().toUtc());
  final _open = <String>{};

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _openPathAt(_focus);
  }

  @override
  void didUpdateWidget(DashaTab old) {
    super.didUpdateWidget(old);
    if (old.analysis != widget.analysis) {
      _open.clear();
      _openPathAt(_focus);
    }
  }

  DashaSystem<Object> _system() {
    final c = widget.analysis.chart;
    final moon = c.grahas[Graha.moon]!.longitude;
    final year = widget.settings.dashaYear;
    return switch (_kind) {
      DashaKind.vimshottari => VimshottariDasha(
        moonLongitude: moon,
        birthJd: c.jdUt,
        year: year,
      ),
      DashaKind.yogini => YoginiDasha(
        moonLongitude: moon,
        birthJd: c.jdUt,
        year: year,
      ),
      DashaKind.chara => CharaDasha(chart: c, birthJd: c.jdUt, year: year),
      _Nak(:final kind) => NakshatraDasha(
        kind,
        moonLongitude: moon,
        birthJd: c.jdUt,
        year: year,
      ),
      _ => throw StateError('unknown dasha'),
    } as DashaSystem<Object>;
  }

  int get _depth => _kind == DashaKind.vimshottari ? 5 : 3;

  void _openPathAt(double jd) {
    final path = _system().pathAt(jd, depth: _depth);
    // Open all but the deepest level so the running period is visible.
    for (final p in path.take(_depth == 5 ? 3 : 2)) {
      _open.add(_periodKey(p));
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = context.l10n;
    final t = context.terms;
    final c = widget.analysis.chart;
    final offset = c.birth.utcOffsetHours + c.birth.dstHours;
    final sys = _system();
    final theme = Theme.of(context);
    final f = _Fmt(context, c.jdUt, offset);

    final path = sys.pathAt(_focus, depth: _depth);
    final p0 = widget.analysis.panchang;
    final dayBirth = p0.sunriseJd != null && p0.sunsetJd != null
        ? c.jdUt >= p0.sunriseJd! && c.jdUt < p0.sunsetJd!
        : null;
    final note = switch (_kind) {
      DashaKind.yogini => l10n.yoginiNote,
      DashaKind.chara => l10n.charaNote(
        (sys as CharaDasha).forward ? l10n.forwards : l10n.backwards,
      ),
      _Nak(:final kind) => () {
        final applies = nakshatraDashaApplies(kind, c, dayBirth: dayBirth);
        return '${t.nakshatraDashaRule(kind)} · ${switch (applies) {
          true => l10n.dashaApplies,
          false => l10n.dashaNotApplies,
          null => l10n.dashaApplyUnknown,
        }}';
      }(),
      _ => null,
    };
    String kindLabel(DashaKind k) => switch (k) {
      DashaKind.vimshottari => l10n.vimshottari,
      DashaKind.yogini => l10n.yoginiDasha,
      DashaKind.chara => l10n.charaDasha,
      _Nak(:final kind) => '${t.nakshatraDasha(kind)} (${kind.totalYears})',
      _ => '',
    };

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 12),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButtonFormField<DashaKind>(
            initialValue: _kind,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.dashaSystem,
              border: const OutlineInputBorder(),
              isDense: true,
            ),
            items: [
              for (final k in DashaKind.all)
                DropdownMenuItem(value: k, child: Text(kindLabel(k))),
            ],
            onChanged: (v) => setState(() {
              _kind = v!;
              _open.clear();
              _openPathAt(_focus);
            }),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  l10n.runningAt(f.date(_focus)),
                  style: theme.textTheme.titleSmall,
                ),
              ),
              TextButton(
                onPressed: () => setState(() {
                  _focus = jdOf(DateTime.now().toUtc());
                  _openPathAt(_focus);
                }),
                child: Text(l10n.today),
              ),
              TextButton(
                onPressed: () async {
                  final now = dateOfJd(_focus, offset);
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: now,
                    firstDate: dateOfJd(sys.mahadashas.first.start, offset),
                    lastDate: dateOfJd(sys.mahadashas.last.end - 1, offset),
                  );
                  if (picked == null) return;
                  setState(() {
                    _focus = jdOf(
                      DateTime.utc(
                        picked.year,
                        picked.month,
                        picked.day,
                        12,
                      ).subtract(Duration(minutes: (offset * 60).round())),
                    );
                    _open.clear();
                    _openPathAt(_focus);
                  });
                },
                child: Text(l10n.jumpToDate),
              ),
            ],
          ),
        ),
        if (path.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
            child: _RunningCard(path: path, f: f),
          ),
        if (note != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Text(note, style: theme.textTheme.bodySmall),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SegmentedButton<bool>(
            segments: [
              ButtonSegment(
                value: true,
                icon: const Icon(Icons.table_rows_outlined),
                label: Text(l10n.dashaViewTable),
              ),
              ButtonSegment(
                value: false,
                icon: const Icon(Icons.account_tree_outlined),
                label: Text(l10n.dashaViewTree),
              ),
            ],
            selected: {_tableView},
            onSelectionChanged: (s) => setState(() => _tableView = s.first),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Text(
            _tableView ? l10n.dashaTableHint : l10n.dashaTreeHint,
            style: theme.textTheme.bodySmall,
          ),
        ),
        if (_tableView)
          for (final maha in sys.mahadashas)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: _MahaBlock(
                maha: maha,
                subs: sys.subPeriods(maha),
                focus: _focus,
                f: f,
                yearDays: widget.settings.dashaYear.days,
                onTapSub: _depth > 2
                    ? (p) => _openSheet(context, sys, p, f)
                    : null,
              ),
            )
        else ...[
          _TreeHeader(),
          const Divider(height: 1),
          ..._treeRows(
            context,
            sys: sys,
            periods: sys.mahadashas,
            open: _open,
            depth: _depth,
            focus: _focus,
            f: f,
            toggle: (k) => setState(() => _open.contains(k) ? _open.remove(k) : _open.add(k)),
          ),
        ],
      ],
    );
  }

  /// Pratyantar and deeper periods of one antardasha, in a sheet.
  void _openSheet(
    BuildContext context,
    DashaSystem<Object> sys,
    DashaPeriod<Object> antar,
    _Fmt f,
  ) {
    final open = <String>{};
    final run = sys.pathAt(_focus, depth: _depth);
    for (final p in run.skip(2).take(_depth - 3)) {
      open.add(_periodKey(p));
    }
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.7,
          maxChildSize: 0.95,
          builder: (ctx, scroll) => ListView(
            controller: scroll,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                child: Text(
                  ctx.l10n.subPeriodsOf(f.chain(antar)),
                  style: Theme.of(ctx).textTheme.titleMedium,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Text(
                  '${f.date(antar.start)} – ${f.date(antar.end)}',
                  style: tabular(Theme.of(ctx).textTheme.bodyMedium!),
                ),
              ),
              _TreeHeader(),
              const Divider(height: 1),
              ..._treeRows(
                ctx,
                sys: sys,
                periods: sys.subPeriods(antar),
                open: open,
                depth: _depth,
                focus: _focus,
                f: f,
                toggle: (k) => setSheet(() => open.contains(k) ? open.remove(k) : open.add(k)),
                baseLevel: 3,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

String _periodKey(DashaPeriod<Object> p) =>
    '${p.level}:${p.start.toStringAsFixed(6)}';

/// Date, name and age formatting shared by the views.
class _Fmt {
  _Fmt(this.context, this.birthJd, this.offset);
  final BuildContext context;
  final double birthJd;
  final double offset;

  String name(Object lord) {
    final t = context.terms;
    return switch (lord) {
      Graha g => t.graha(g),
      Yogini y => '${t.yogini(y)} (${t.graha(y.graha)})',
      Rashi r => t.rashi(r),
      _ => '$lord',
    };
  }

  /// Short name for chains such as "Gu/Sh".
  String short(Object lord) {
    final t = context.terms;
    return switch (lord) {
      Graha g => t.grahaShort(g),
      Yogini y => t.yogini(y),
      Rashi r => t.rashi(r),
      _ => '$lord',
    };
  }

  /// "Jupiter/Venus/Moon": the period with its enclosing lords.
  String chain(DashaPeriod<Object> p) =>
      [for (final l in p.parents) name(l), name(p.lord)].join('/');

  String date(double jd) {
    final d = dateOfJd(jd, offset);
    return '${d.day.toString().padLeft(2, '0')}/'
        '${d.month.toString().padLeft(2, '0')}/${d.year}';
  }

  String age(double jd) =>
      jd < birthJd ? '—' : ((jd - birthJd) / 365.25).toStringAsFixed(1);
}

/// Maha → prana running now, one row per level with its dates.
class _RunningCard extends StatelessWidget {
  const _RunningCard({required this.path, required this.f});
  final List<DashaPeriod<Object>> path;
  final _Fmt f;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final look = context.look;
    final t = context.terms;
    final mono = tabular(theme.textTheme.bodyMedium!);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: look.sectionBg,
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Text(
              context.l10n.currentDasha,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: look.saffron ? const Color(0xFF6E1410) : theme.colorScheme.primary,
              ),
            ),
          ),
          for (final (i, p) in path.indexed)
            Container(
              color: i.isOdd ? look.stripe : null,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Row(
                children: [
                  SizedBox(
                    width: 104,
                    child: Text(
                      t.dashaLevel(p.level),
                      style: mono.copyWith(color: look.label),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      f.name(p.lord),
                      style: mono.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Text(
                    '${f.date(p.start)} – ${f.date(p.end)}',
                    style: mono.copyWith(fontSize: (mono.fontSize ?? 14) - 1),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// One mahadasha with all its antardashas (AstroSage / almanac layout).
class _MahaBlock extends StatelessWidget {
  const _MahaBlock({
    required this.maha,
    required this.subs,
    required this.focus,
    required this.f,
    required this.yearDays,
    this.onTapSub,
  });

  final DashaPeriod<Object> maha;
  final List<DashaPeriod<Object>> subs;
  final double focus;
  final _Fmt f;
  final double yearDays;
  final void Function(DashaPeriod<Object>)? onTapSub;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final look = context.look;
    final l10n = context.l10n;
    final t = context.terms;
    final mono = tabular(theme.textTheme.bodyMedium!);
    final running = maha.contains(focus);
    final years = (maha.end - maha.start) / yearDays;
    final yearsText = (years - years.round()).abs() < 0.02
        ? '${years.round()}'
        : years.toStringAsFixed(1);
    final accent = theme.colorScheme.primary;
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
        side: running ? BorderSide(color: accent, width: 1.6) : BorderSide.none,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: running ? accent : look.sectionBg,
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${f.name(maha.lord)} ${t.dashaLevel(1)}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: running
                          ? theme.colorScheme.onPrimary
                          : (look.saffron
                                ? const Color(0xFF6E1410)
                                : theme.colorScheme.primary),
                    ),
                  ),
                ),
                Text(
                  l10n.yearsValue(yearsText),
                  style: mono.copyWith(
                    color: running ? theme.colorScheme.onPrimary : look.label,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 2),
            child: Text(
              '${f.date(maha.start)} – ${f.date(maha.end)}',
              style: mono.copyWith(color: look.label, fontWeight: FontWeight.w600),
            ),
          ),
          for (final (i, p) in subs.indexed)
            _subRow(context, i, p, mono, look),
          const SizedBox(height: 4),
        ],
      ),
    );
  }

  Widget _subRow(
    BuildContext context,
    int i,
    DashaPeriod<Object> p,
    TextStyle mono,
    AppLook look,
  ) {
    final theme = Theme.of(context);
    final now = p.contains(focus);
    final past = p.end <= f.birthJd;
    final style = mono.copyWith(
      fontWeight: now ? FontWeight.bold : null,
      color: now
          ? theme.colorScheme.primary
          : past
          ? theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.6)
          : null,
    );
    return Material(
      color: now
          ? theme.colorScheme.primary.withValues(alpha: 0.14)
          : i.isOdd
          ? look.stripe
          : Colors.transparent,
      child: InkWell(
        onTap: onTapSub == null ? null : () => onTapSub!(p),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${f.short(maha.lord)}/${f.name(p.lord)}',
                  style: style,
                ),
              ),
              Text(
                past
                    ? context.l10n.beforeBirth
                    : '${f.date(p.start)} – ${f.date(p.end)}',
                style: style,
              ),
              if (onTapSub != null)
                Icon(Icons.chevron_right, size: 18, color: look.label),
            ],
          ),
        ),
      ),
    );
  }
}

class _TreeHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(36, 8, 8, 4),
      child: Row(
        children: [
          Expanded(child: Text(l10n.colLord, style: theme.textTheme.labelMedium)),
          Text('${l10n.colFrom} – ${l10n.colTo}', style: theme.textTheme.labelMedium),
          const SizedBox(width: 8),
          SizedBox(
            width: 40,
            child: Text(
              l10n.colAge,
              textAlign: TextAlign.end,
              style: theme.textTheme.labelMedium,
            ),
          ),
        ],
      ),
    );
  }
}

/// Tap-to-open rows; sub-periods are named with their parents ("Gu/Sh").
List<Widget> _treeRows(
  BuildContext context, {
  required DashaSystem<Object> sys,
  required List<DashaPeriod<Object>> periods,
  required Set<String> open,
  required int depth,
  required double focus,
  required _Fmt f,
  required void Function(String key) toggle,
  int baseLevel = 1,
}) {
  final theme = Theme.of(context);
  final mono = tabular(theme.textTheme.bodyMedium!);
  final rows = <Widget>[];
  void add(List<DashaPeriod<Object>> list) {
    for (final p in list) {
      final running = p.contains(focus);
      final key = _periodKey(p);
      final canOpen = p.level < depth;
      final isOpen = open.contains(key);
      final label = p.level == 1
          ? f.name(p.lord)
          : '${[for (final l in p.parents) f.short(l)].join('/')}/${f.name(p.lord)}';
      rows.add(
        Material(
          color: running
              ? theme.colorScheme.primary.withValues(alpha: 0.10 + 0.05 * p.level)
              : Colors.transparent,
          child: InkWell(
            onTap: canOpen ? () => toggle(key) : null,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                8.0 + 16 * (p.level - baseLevel),
                8,
                8,
                8,
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 20,
                    child: canOpen
                        ? Icon(
                            isOpen ? Icons.expand_more : Icons.chevron_right,
                            size: 18,
                          )
                        : null,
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
                  Text('${f.date(p.start)} – ${f.date(p.end)}', style: mono),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 40,
                    child: Text(
                      f.age(p.start),
                      textAlign: TextAlign.end,
                      style: mono.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      if (isOpen && canOpen) add(sys.subPeriods(p));
    }
  }

  add(periods);
  return rows;
}
