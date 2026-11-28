import 'package:jyotish_core/jyotish_core.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/test_ephemeris.dart';

void main() {
  late Ephemeris eph;
  late RasiChart birth;
  setUpAll(() async {
    eph = await loadTestEphemeris();
    birth = RasiChart.calculate(
    eph,
    const BirthData(
      year: 1950, month: 3, day: 3, hour: 5, minute: 10,
      latitude: 19 + 4 / 60, longitude: 72 + 52 / 60, utcOffsetHours: 5.5,
      placeName: 'Mumbai',
    ),
  );
  });

  test('varsha pravesh: Sun back on its birth longitude', () {
    for (final age in [1, 30, 76]) {
      final v = Varshphal.of(eph, birth, age);
      final d = (v.chart.grahas[Graha.sun]!.longitude -
              birth.grahas[Graha.sun]!.longitude)
          .abs();
      expect(d, lessThan(1 / 3600), reason: 'age $age');
      // About a year after the previous return, near the birthday.
      expect(v.nextJdUt - v.jdUt, closeTo(365.256, 0.05));
      final dt = DateTime.fromMillisecondsSinceEpoch(
          ((v.jdUt - 2440587.5) * 86400000).round(), isUtc: true);
      expect(dt.year, 1950 + age);
      expect((dt.month == 3 && dt.day <= 6) || (dt.month == 2 && dt.day >= 28), isTrue,
          reason: '$dt');
    }
  });

  test('muntha moves one sign a year; mudda covers the year', () {
    final v = Varshphal.of(eph, birth, 76);
    expect(v.muntha, Rashi.values[(birth.lagna.rashi.index + 76) % 12]);
    expect(v.mudda.length, 9);
    expect(v.mudda.first.start, v.jdUt);
    expect(v.mudda.last.end, closeTo(v.nextJdUt, 1e-6));
    expect(v.offices.length, 5);
    // Ashlesha (9) + 76 → nakshatra index (8 + 76) % 27 = 3, Rohini: Moon.
    expect(v.mudda.first.lord, Graha.moon);
  });
}
