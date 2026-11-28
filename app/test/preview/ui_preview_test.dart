// Renders the AstroSage-style icon screens to PNGs for a visual check.
// Skipped in the normal suite (needs Windows fonts). Run with
//   PREVIEW_OUT=build/preview flutter test test/preview
import 'dart:io';
import 'dart:ui' as ui;

import 'package:astro_app/app/icons.dart';
import 'package:astro_app/app/theme.dart';
import 'package:astro_app/features/chart_view/presentation/chart_sections.dart';
import 'package:astro_app/l10n/gen/app_localizations.dart';
import 'package:astro_app/l10n/l10n.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart' show FontLoader;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> _font(String family, String path) async {
  final l = FontLoader(family)
    ..addFont(File(path).readAsBytes().then((b) => b.buffer.asByteData()));
  await l.load();
}

void main() {
  final out = Platform.environment['PREVIEW_OUT'];
  if (out == null) return;
  setUpAll(() async {
    await _font('Nirmala', r'C:\Windows\Fonts\Nirmala.ttc');
    await _font(
      'MaterialIcons',
      r'C:\Users\addya\flutter\bin\cache\artifacts\material_fonts\materialicons-regular.otf',
    );
    Directory(out).createSync(recursive: true);
  });

  Future<void> shot(
    WidgetTester tester,
    String name,
    Widget Function(BuildContext) body, {
    UiLook look = UiLook.saffron,
  }) async {
    tester.view.physicalSize = const Size(1080, 2000);
    tester.view.devicePixelRatio = 2.6;
    final base = appTheme(look);
    final theme = base.copyWith(
      textTheme: base.textTheme.apply(fontFamily: 'Nirmala'),
      primaryTextTheme: base.primaryTextTheme.apply(fontFamily: 'Nirmala'),
    );
    final key = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: theme.copyWith(
            tabBarTheme: theme.tabBarTheme.copyWith(
              labelStyle: const TextStyle(fontFamily: 'Nirmala', fontSize: 14),
              unselectedLabelStyle: const TextStyle(
                fontFamily: 'Nirmala',
                fontSize: 14,
              ),
            ),
            appBarTheme: theme.appBarTheme.copyWith(
              titleTextStyle: theme.appBarTheme.titleTextStyle?.copyWith(
                fontFamily: 'Nirmala',
              ),
            ),
          ),
          locale: const Locale('hi'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(builder: body),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      final ro =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final img = await ro.toImage(pixelRatio: 1);
      final png = await img.toByteData(format: ui.ImageByteFormat.png);
      File('$out/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
    });
  }

  for (final look in UiLook.values) {
    testWidgets('chart screen ${look.name}', (tester) async {
      await shot(
        tester,
        'chart_${look.name}',
        look: look,
        (context) => DefaultTabController(
          length: ChartSection.values.length,
          child: Scaffold(
            appBar: AppBar(
              title: const Text('GoldenMumbai'),
              actions: const [
                Icon(Icons.edit_outlined),
                SizedBox(width: 16),
                Icon(Icons.picture_as_pdf_outlined),
                SizedBox(width: 16),
              ],
              bottom: TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                labelPadding: const EdgeInsets.symmetric(horizontal: 12),
                tabs: [
                  for (final sec in ChartSection.values)
                    Tab(
                      height: 62,
                      iconMargin: const EdgeInsets.only(bottom: 3),
                      icon: IconTheme.merge(
                        data: const IconThemeData(size: 22),
                        child: sec.glyph,
                      ),
                      text: sectionLabel(context, sec),
                    ),
                ],
              ),
            ),
            body: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                Container(
                  height: 300,
                  color: context.look.cardBg,
                  alignment: Alignment.center,
                  child: const Text('[कुंडली चार्ट]'),
                ),
                const SizedBox(height: 10),
                const SectionGrid(),
              ],
            ),
          ),
        ),
      );
    });

    testWidgets('home ${look.name}', (tester) async {
      await shot(tester, 'home_${look.name}', look: look, (context) {
        final l10n = context.l10n;
        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.chartsTitle),
            actions: const [Icon(Icons.tune), SizedBox(width: 16)],
          ),
          body: Column(
            children: [
              Material(
                color: Theme.of(context).colorScheme.surfaceContainerLow,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: LayoutBuilder(
                    builder: (context, box) {
                      final tiles = [
                        (const Glyph.kundli(), l10n.newChart),
                        (const Glyph.icon(Icons.favorite), l10n.matching),
                        (const Glyph.icon(Icons.calendar_month), l10n.panchang),
                        (const Glyph.icon(Icons.settings), l10n.settings),
                      ];
                      return Row(
                        children: [
                          for (final (g, label) in tiles)
                            IconTile(
                              glyph: g,
                              label: label,
                              width: box.maxWidth / 4,
                              size: 58,
                              onTap: () {},
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              for (final n in ['GoldenKolkata', 'GoldenMumbai', 'TestChart'])
                ListTile(
                  leading: CircleAvatar(child: Text(n[0])),
                  title: Text(n),
                  subtitle: const Text('03 मार्च 1950 · 05:10:00 · Mumbai'),
                ),
            ],
          ),
        );
      });
    });

    testWidgets('panchang ${look.name}', (tester) async {
      await shot(tester, 'panchang_${look.name}', look: look, (context) {
        final l10n = context.l10n;
        return Scaffold(
          appBar: AppBar(title: Text(l10n.panchang)),
          body: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              Container(height: 150, color: context.look.banner),
              const SizedBox(height: 8),
              SizedBox(
                height: 104,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final (i, glyph, label) in [
                      (0, Icons.wb_twilight, l10n.secToday),
                      (1, Icons.schedule, l10n.secHora),
                      (2, Icons.timelapse, l10n.secChogadia),
                      (3, Icons.brightness_6_outlined, l10n.secGowri),
                      (4, Icons.alarm_on, l10n.secMuhurta),
                      (5, Icons.change_history, l10n.secLagnaTable),
                    ])
                      IconTile(
                        glyph: Glyph.icon(glyph),
                        label: label,
                        size: 48,
                        width: 78,
                        selected: i == 0,
                        onTap: () {},
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      });
    });
  }
}
