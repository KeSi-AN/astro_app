import '../chart/rasi_chart.dart';
import '../dasha/dasha.dart';
import '../ephemeris/ephemeris.dart';
import '../model/birth_data.dart';
import '../model/settings.dart';
import '../model/enums.dart';
import '../rules/vimshottari.dart';


/// The five office-holders (Panchadhikari) of the Tajik annual chart.
enum VarshaOffice { munthesh, janmaLagnesh, varshaLagnesh, triRashiPati, dinaRatriPati }

/// Tri-rashi lords by varsha lagna: (day, night). Tajika Neelakanthi.
const _triRashi = <Rashi, (Graha, Graha)>{
  Rashi.aries: (Graha.sun, Graha.jupiter),
  Rashi.taurus: (Graha.venus, Graha.moon),
  Rashi.gemini: (Graha.saturn, Graha.mercury),
  Rashi.cancer: (Graha.venus, Graha.mars),
  Rashi.leo: (Graha.jupiter, Graha.sun),
  Rashi.virgo: (Graha.moon, Graha.venus),
  Rashi.libra: (Graha.mercury, Graha.saturn),
  Rashi.scorpio: (Graha.mars, Graha.venus),
  Rashi.sagittarius: (Graha.saturn, Graha.saturn),
  Rashi.capricorn: (Graha.mars, Graha.mars),
  Rashi.aquarius: (Graha.jupiter, Graha.jupiter),
  Rashi.pisces: (Graha.moon, Graha.moon),
};

/// Varshphal (Tajik annual chart) for the year that begins when the Sun
/// returns to its birth longitude for the [age]-th time.
class Varshphal {
  Varshphal._({
    required this.age,
    required this.jdUt,
    required this.nextJdUt,
    required this.chart,
    required this.dayChart,
    required this.muntha,
    required this.offices,
    required this.mudda,
  });

  /// Completed years at the start of this varsha (0 = birth itself).
  final int age;

  /// Varsha pravesh (JD UT) and the next one, which ends this year.
  final double jdUt, nextJdUt;

  /// Chart cast for the varsha pravesh at the birth place.
  final RasiChart chart;

  /// Sun above the horizon at the varsha pravesh.
  final bool dayChart;

  /// Muntha: the birth lagna sign moved on one sign per year.
  final Rashi muntha;

  /// House of the Muntha counted from the varsha lagna (1–12).
  int get munthaHouse => (muntha.index - chart.lagna.rashi.index) % 12 + 1;

  final Map<VarshaOffice, Graha> offices;

  /// Mudda dasha: Vimshottari compressed into this varsha.
  final List<DashaPeriod<Graha>> mudda;

  /// Mudda antardashas of [p] (same proportions as Vimshottari).
  List<DashaPeriod<Graha>> muddaSub(DashaPeriod<Graha> p) =>
      proportionalSubPeriods(
        p,
        vimshottariOrder,
        p.lord,
        (g) => vimshottariYears[g]!,
        vimshottariTotal,
      );

  /// Sidereal Sun longitude at [jd] (same settings as [birth]).
  static double _sun(Ephemeris eph, double jd, CalcSettings s) =>
      eph.position(jd, Graha.sun, s).longitude;

  /// JD UT when the Sun next reaches [target] after roughly [guess].
  static double solarReturn(
    Ephemeris eph,
    double guess,
    double target,
    CalcSettings s,
  ) {
    var jd = guess;
    for (var i = 0; i < 12; i++) {
      final d = (norm360(target - _sun(eph, jd, s)) + 180) % 360 - 180;
      final speed = eph.position(jd, Graha.sun, s).speed;
      jd += d / (speed == 0 ? 0.9856 : speed);
      if (d.abs() < 1e-7) break;
    }
    return jd;
  }

  static Varshphal of(Ephemeris eph, RasiChart birth, int age) {
    final s = birth.settings;
    final b = birth.birth;
    final natalSun = birth.grahas[Graha.sun]!.longitude;
    // The sidereal year is the Sun's return period.
    const year = 365.256363;
    final jd = age == 0
        ? birth.jdUt
        : solarReturn(eph, birth.jdUt + age * year, natalSun, s);
    final next = solarReturn(eph, birth.jdUt + (age + 1) * year, natalSun, s);

    // Cast the chart in the birth place's standard time.
    final offset = b.utcOffsetHours;
    final local = DateTime.fromMillisecondsSinceEpoch(
      ((jd - 2440587.5) * 86400000 + offset * 3600000).round(),
      isUtc: true,
    );
    final chart = age == 0
        ? birth
        : RasiChart.calculate(
            eph,
            BirthData(
              year: local.year,
              month: local.month,
              day: local.day,
              hour: local.hour,
              minute: local.minute,
              second: local.second,
              latitude: b.latitude,
              longitude: b.longitude,
              utcOffsetHours: offset,
              placeName: b.placeName,
            ),
            s,
          );

    // Day or night: is the varsha pravesh between a sunrise and its sunset?
    var rise = eph.sunEvent(jd - 1, b.latitude, b.longitude, rise: true);
    if (rise != null && rise > jd) {
      rise = eph.sunEvent(jd - 2, b.latitude, b.longitude, rise: true);
    }
    final set = rise == null
        ? null
        : eph.sunEvent(rise, b.latitude, b.longitude, rise: false);
    final day = rise != null && set != null && jd >= rise && jd < set;

    final lagna = chart.lagna.rashi;
    final muntha = Rashi.values[(birth.lagna.rashi.index + age) % 12];
    final tri = _triRashi[lagna]!;
    final offices = {
      VarshaOffice.munthesh: muntha.lord,
      VarshaOffice.janmaLagnesh: birth.lagna.rashi.lord,
      VarshaOffice.varshaLagnesh: lagna.lord,
      VarshaOffice.triRashiPati: day ? tri.$1 : tri.$2,
      VarshaOffice.dinaRatriPati: day
          ? chart.grahas[Graha.sun]!.rashi.lord
          : chart.grahas[Graha.moon]!.rashi.lord,
    };

    // Mudda dasha: start from the lord of (janma nakshatra + age − 2) mod 9
    // in the order Sun, Moon, Mars, Rahu, Jupiter, Saturn, Mercury, Ketu,
    // Venus — i.e. the Vimshottari lord of the nakshatra 'age' places on
    // from the birth star. Full periods share the year 120 parts.
    final janma = Nakshatra.ofLongitude(birth.grahas[Graha.moon]!.longitude);
    final first = Nakshatra.values[(janma.index + age) % 27].lord;
    final span = next - jd;
    final mudda = <DashaPeriod<Graha>>[];
    var t = jd;
    final i0 = vimshottariOrder.indexOf(first);
    for (var k = 0; k < 9; k++) {
      final g = vimshottariOrder[(i0 + k) % 9];
      final len = span * vimshottariYears[g]! / vimshottariTotal;
      mudda.add(DashaPeriod(lord: g, start: t, end: t + len, level: 1));
      t += len;
    }

    return Varshphal._(
      age: age,
      jdUt: jd,
      nextJdUt: next,
      chart: chart,
      dayChart: day,
      muntha: muntha,
      offices: offices,
      mudda: mudda,
    );
  }
}
