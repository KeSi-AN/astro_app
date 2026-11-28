// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String startError(Object error) {
    return 'Could not start: $error';
  }

  @override
  String get chartsTitle => 'Charts';

  @override
  String get settings => 'Settings';

  @override
  String get searchCharts => 'Search by name or place';

  @override
  String get newChart => 'New chart';

  @override
  String loadChartsError(Object error) {
    return 'Could not load charts: $error';
  }

  @override
  String get noChartsYet => 'No charts yet.\nTap \"New chart\" to add one.';

  @override
  String noChartMatches(Object query) {
    return 'No chart matches \"$query\".';
  }

  @override
  String get edit => 'Edit';

  @override
  String get duplicate => 'Duplicate';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get deleteChartTitle => 'Delete chart?';

  @override
  String deleteChartBody(Object name) {
    return '\"$name\" will be removed from this phone. This cannot be undone.';
  }

  @override
  String get copySuffix => '(copy)';

  @override
  String get editChart => 'Edit chart';

  @override
  String get pasteDetails => 'Paste details';

  @override
  String get name => 'Name';

  @override
  String get enterName => 'Enter a name';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get gender => 'Gender';

  @override
  String get dateLabel => 'Date (DD/MM/YYYY)';

  @override
  String get dateError => 'DD/MM/YYYY, 1800–2399';

  @override
  String get timeLabel => 'Time (24h, HH:MM:SS)';

  @override
  String get timeError => 'e.g. 22:45:10';

  @override
  String get birthPlace => 'Birth place';

  @override
  String get optional => 'Optional';

  @override
  String get maritalStatus => 'Marital status';

  @override
  String get occupation => 'Occupation';

  @override
  String get notes => 'Notes';

  @override
  String get saveAndOpen => 'Save & open';

  @override
  String get save => 'Save';

  @override
  String get choosePlace => 'Choose the birth place.';

  @override
  String get checkTimeZone => 'Check the time zone.';

  @override
  String get enterOffset => 'Enter the UTC offset, e.g. 5:30';

  @override
  String unknownZone(Object zone) {
    return 'Unknown time zone \"$zone\". Use a manual offset.';
  }

  @override
  String get noDetailsFound => 'No birth details found in that text.';

  @override
  String get noDateFound => 'No date found: enter it below.';

  @override
  String get noTimeFound => 'No time found: enter it below.';

  @override
  String placeMatched(Object place) {
    return 'Place matched to $place. Tap the place to change it.';
  }

  @override
  String placeNeedsChoosing(Object place) {
    return 'Place \"$place\" needs choosing.';
  }

  @override
  String noteMonthFirst(Object a, Object b) {
    return 'Date read as month/day ($a/$b), since $b is not a valid month.';
  }

  @override
  String get noteDayFirst =>
      'Date read as day/month (Indian order). Check it isn\'t month/day.';

  @override
  String noteAfterMidnight(Object time) {
    return 'Night time read as $time after midnight. Check the date.';
  }

  @override
  String noteNoAmPm(Object time) {
    return 'No AM/PM given: time read as 24-hour ($time).';
  }

  @override
  String get pasteTitle => 'Paste birth details';

  @override
  String get pasteHint =>
      'e.g.\nName: Rahul Sharma\nDOB 12/03/1990, 10:45 am\nPlace: Lucknow';

  @override
  String get fillForm => 'Fill form';

  @override
  String get timeZone => 'Time zone';

  @override
  String get birthTimeIsIn => 'Birth time is in';

  @override
  String get utcOffset => 'UTC offset';

  @override
  String get dstWarHours => 'DST / war time (h)';

  @override
  String standardOffset(Object offset) {
    return 'Standard $offset';
  }

  @override
  String dstPlus(Object hours) {
    return 'DST +${hours}h';
  }

  @override
  String warTimePlus(Object hours) {
    return 'War time +${hours}h';
  }

  @override
  String get lmtCorrection => 'LMT correction';

  @override
  String get warTimeSwitch => 'Recorded time includes war time (+1h)';

  @override
  String get tzPre1906 =>
      'Before 1906 India had no single standard time. Local mean time is assumed; switch if the record used Madras or Calcutta time.';

  @override
  String get tzBombay =>
      'Bombay kept its own Bombay Time (UTC+4:51) until 1955. If the birth was recorded in Bombay Time, choose it above.';

  @override
  String get tzCalcutta =>
      'Calcutta kept its own Calcutta Time (UTC+5:53:20) until 1948. If the birth was recorded in Calcutta Time, choose it above.';

  @override
  String get tzNonExistent =>
      'This time did not exist here (clocks were moved forward). Check the recorded time or set the offset manually.';

  @override
  String get tzAmbiguous =>
      'Clocks went back around this time, so it may have occurred twice. Confirm whether daylight saving was still on.';

  @override
  String get tzWarOn =>
      'War time was in force (clocks 1 hour ahead of IST, UTC+6:30). Turn this off only if the recorded time was in IST.';

  @override
  String get tzWarOff =>
      'War-time hour removed: the recorded time is treated as IST (UTC+5:30).';

  @override
  String get placeSearchHint => 'Town or village (add \", state\" to narrow)';

  @override
  String get placeSearchLatin =>
      'Type place names in English letters, e.g. Lucknow.';

  @override
  String get clear => 'Clear';

  @override
  String get noPlaceFound =>
      'No place found. Try another spelling, or enter the coordinates yourself.';

  @override
  String get enterCoordinates => 'Enter coordinates manually';

  @override
  String get geonamesCredit =>
      'Place data © GeoNames (geonames.org), CC BY 4.0';

  @override
  String get placeByCoordinates => 'Place by coordinates';

  @override
  String get placeName => 'Place name';

  @override
  String get required => 'Required';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitudeGeo => 'Longitude';

  @override
  String get latError => 'e.g. 27.15 or 27N09';

  @override
  String get lonError => 'e.g. 78.0 or 078E00';

  @override
  String get zoneError => 'An IANA zone like Asia/Kolkata';

  @override
  String get use => 'Use';

  @override
  String get editBirthDetails => 'Edit birth details';

  @override
  String get tabChart => 'Chart';

  @override
  String get tabPlanets => 'Planets';

  @override
  String get tabBhava => 'Bhava';

  @override
  String get tabDetails => 'Details';

  @override
  String get tabFriendship => 'Friendship';

  @override
  String get tabKarakas => 'Karakas';

  @override
  String get chartNotFound => 'Chart not found';

  @override
  String get chartLegend =>
      '* retrograde  ^ combust  ◻ vargottama  ↑ exalted  ↓ debilitated';

  @override
  String get chalitNorthOnly =>
      'Chalit is always shown North Indian (house-based).';

  @override
  String get tapPlanet => 'Tap a planet for details.';

  @override
  String get navamshaTitle => 'Navamsha (D9)';

  @override
  String get chalitTitle => 'Chalit (Sripati)';

  @override
  String get sign => 'Sign';

  @override
  String withLord(Object name, Object lord) {
    return '$name (lord $lord)';
  }

  @override
  String get degreeInSignLabel => 'Longitude';

  @override
  String nakshatraPada(Object nakshatra, Object pada) {
    return '$nakshatra, pada $pada';
  }

  @override
  String get starSubLords => 'Star / sub / sub-sub lord';

  @override
  String get houseWholeSign => 'House (whole sign)';

  @override
  String get chalitBhava => 'Chalit bhava';

  @override
  String get navamsha => 'Navamsha';

  @override
  String get dignity => 'Dignity';

  @override
  String get motion => 'Motion';

  @override
  String get retrograde => 'Retrograde';

  @override
  String get direct => 'Direct';

  @override
  String get speed => 'Speed';

  @override
  String speedValue(Object value) {
    return '$value°/day';
  }

  @override
  String get combust => 'Combust';

  @override
  String get vargottama => 'Vargottama';

  @override
  String get yes => 'Yes';

  @override
  String get colPlanet => 'Planet';

  @override
  String get colDegree => 'Degree';

  @override
  String get colNakshatra => 'Nakshatra';

  @override
  String get colStar => 'Star';

  @override
  String get colSub => 'Sub';

  @override
  String get flagRetro => 'R';

  @override
  String get flagCombust => 'C';

  @override
  String get flagVargottama => 'V';

  @override
  String get planetsLegend =>
      'R retrograde · C combust · V vargottama. Dignity uses the compound (five-fold) relationship with the sign lord.';

  @override
  String get bhavaTitle => 'Bhava chalit (Sripati)';

  @override
  String get colBhava => 'Bhava';

  @override
  String get colStart => 'Start (sandhi)';

  @override
  String get colMadhya => 'Madhya';

  @override
  String get colEnd => 'End';

  @override
  String get colPlanets => 'Planets';

  @override
  String get chalitDiffers =>
      'Planets whose chalit bhava differs from their sign house:';

  @override
  String chalitShift(Object planet, Object house, Object bhava) {
    return '$planet: house $house → bhava $bhava';
  }

  @override
  String get none => 'None';

  @override
  String get kpCuspsTitle => 'Placidus cusps (KP)';

  @override
  String get colCusp => 'Cusp';

  @override
  String get colLongitude => 'Longitude';

  @override
  String get birthDetails => 'Birth details';

  @override
  String get date => 'Date';

  @override
  String get time => 'Time';

  @override
  String get place => 'Place';

  @override
  String get latLon => 'Latitude / longitude';

  @override
  String get warTime => 'War time';

  @override
  String get dst => 'DST';

  @override
  String hoursValue(Object hours) {
    return '+$hours h';
  }

  @override
  String get lmtAtBirth => 'LMT at birth';

  @override
  String get utAtBirth => 'UT (GMT) at birth';

  @override
  String get julianDay => 'Julian day (UT)';

  @override
  String get ayanamsa => 'Ayanamsa';

  @override
  String get obliquity => 'Obliquity';

  @override
  String get siderealTime => 'Sidereal time';

  @override
  String get panchangAtBirth => 'Panchang at birth';

  @override
  String get hinduWeekday => 'Hindu weekday';

  @override
  String get tithi => 'Tithi';

  @override
  String get nakshatra => 'Nakshatra';

  @override
  String get yoga => 'Yoga';

  @override
  String get karana => 'Karana';

  @override
  String get sunrise => 'Sunrise';

  @override
  String get sunset => 'Sunset';

  @override
  String get dayLength => 'Day length';

  @override
  String get ishtkaal => 'Ishtkaal (ghati)';

  @override
  String get sunriseRule => 'Sunrise rule';

  @override
  String get avakhada => 'Avakhada chakra';

  @override
  String get lagna => 'Lagna';

  @override
  String get rashi => 'Rashi';

  @override
  String get nakshatraPadaLabel => 'Nakshatra-pada';

  @override
  String get varna => 'Varna';

  @override
  String get vashya => 'Vashya';

  @override
  String get yoni => 'Yoni';

  @override
  String get gana => 'Gana';

  @override
  String get nadi => 'Nadi';

  @override
  String get tatva => 'Tatva';

  @override
  String get payaNakshatra => 'Paya (nakshatra)';

  @override
  String get payaMoon => 'Paya (Moon house)';

  @override
  String get nameSyllable => 'Name syllable';

  @override
  String get dashaBalance => 'Dasha balance';

  @override
  String get sunSignIndian => 'Sun sign (Indian)';

  @override
  String get sunSignWestern => 'Sun sign (Western)';

  @override
  String ymd(Object y, Object m, Object d) {
    return '${y}y ${m}m ${d}d';
  }

  @override
  String get naturalTitle => 'Natural (permanent)';

  @override
  String get temporalTitle => 'Temporal (in this chart)';

  @override
  String get compoundTitle => 'Five-fold (compound)';

  @override
  String get friendshipLegend =>
      'GF great friend · F friend · N neutral · E enemy · GE great enemy';

  @override
  String charaKarakasTitle(Object scheme) {
    return 'Chara karakas · $scheme';
  }

  @override
  String get colKaraka => 'Karaka';

  @override
  String get colDegreeInSign => 'Degree in sign';

  @override
  String get rahuBackwards =>
      'Rahu\'s degree is counted backwards (30° − its degree).';

  @override
  String get karakaSchemeHint =>
      'Change to the 8-karaka scheme (with Rahu) in Settings.';

  @override
  String get display => 'Display';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'Same as phone';

  @override
  String get chartStyle => 'Chart style';

  @override
  String get showOuterPlanets => 'Show Uranus, Neptune, Pluto';

  @override
  String get calculation => 'Calculation';

  @override
  String get rahuKetu => 'Rahu / Ketu';

  @override
  String get charaKarakas => 'Chara karakas';

  @override
  String get settingsFootnote =>
      'Defaults match AstroSage: Lahiri, mean node, upper-limb sunrise. Planet positions come from Swiss Ephemeris (Astrodienst, AGPL). Place data © GeoNames, CC BY 4.0.';

  @override
  String get tabVargas => 'Vargas';

  @override
  String get tabDasha => 'Dasha';

  @override
  String get vimshottari => 'Vimshottari';

  @override
  String get yoginiDasha => 'Yogini';

  @override
  String get charaDasha => 'Chara';

  @override
  String get today => 'Today';

  @override
  String get jumpToDate => 'Go to date';

  @override
  String get colLord => 'Lord';

  @override
  String get colFrom => 'From';

  @override
  String get colTo => 'To';

  @override
  String get colAge => 'Age';

  @override
  String runningAt(Object date) {
    return 'Running on $date';
  }

  @override
  String get dashaHint => 'Tap a period to open its sub-periods.';

  @override
  String get currentDasha => 'Running dasha';

  @override
  String get dashaViewTable => 'Antardasha table';

  @override
  String get dashaViewTree => 'Open by tap';

  @override
  String get dashaTableHint =>
      'Every mahadasha with all its antardashas. Tap an antardasha to see its pratyantar, sookshma and prana dashas.';

  @override
  String get dashaTreeHint =>
      'Tap a mahadasha to open its antardashas, then tap again for pratyantar, sookshma and prana.';

  @override
  String subPeriodsOf(Object chain) {
    return 'Sub-periods of $chain';
  }

  @override
  String get beforeBirth => 'before birth';

  @override
  String get dashaYearSetting => 'Dasha year';

  @override
  String charaNote(Object direction) {
    return 'Chara dasha per K.N. Rao: sequence runs $direction from the lagna; antardashas start from the next sign.';
  }

  @override
  String get forwards => 'forwards';

  @override
  String get backwards => 'backwards';

  @override
  String get yoginiNote =>
      'Yogini dasha: 36-year cycle, starting yogini = nakshatra number + 3.';

  @override
  String get vargaTableTitle => 'Sign of each planet in the 16 vargas';

  @override
  String get vargaTableNote =>
      'Numbers are signs: 1 Aries … 12 Pisces; highlighted = same sign as in D1. Tap a varga below to open its chart.';

  @override
  String get divisional => 'D-charts';

  @override
  String get tabStrength => 'Strength';

  @override
  String get ashtakavarga => 'Ashtakavarga';

  @override
  String get shadbala => 'Shadbala';

  @override
  String get bhavaBala => 'Bhava bala';

  @override
  String get bavTitle => 'Bhinnashtakavarga (bindus per sign)';

  @override
  String get savTitle => 'Sarvashtakavarga';

  @override
  String get savByHouse => 'SAV by house from lagna';

  @override
  String prastaraTitle(Object planet) {
    return 'Prastara of $planet';
  }

  @override
  String get avNote =>
      'Signs: 1 Aries … 12 Pisces. Total 337. Houses with 28+ bindus are strong.';

  @override
  String get colTotal => 'Total';

  @override
  String get contributor => 'From';

  @override
  String get sthanaBala => 'Sthana bala';

  @override
  String get uchchaBala => 'Uchcha';

  @override
  String get saptavargajaBala => 'Saptavargaja';

  @override
  String get ojayugmaBala => 'Ojayugma';

  @override
  String get kendradiBala => 'Kendradi';

  @override
  String get drekkanaBala => 'Drekkana';

  @override
  String get digBala => 'Dig bala';

  @override
  String get kalaBala => 'Kala bala';

  @override
  String get nathonnathaBala => 'Nathonnatha';

  @override
  String get pakshaBala => 'Paksha';

  @override
  String get tribhagaBala => 'Tribhaga';

  @override
  String get abdaBala => 'Abda (year)';

  @override
  String get masaBala => 'Masa (month)';

  @override
  String get varaBala => 'Vara (day)';

  @override
  String get horaBala => 'Hora';

  @override
  String get ayanaBala => 'Ayana';

  @override
  String get yuddhaBala => 'Yuddha';

  @override
  String get cheshtaBala => 'Cheshta bala';

  @override
  String get naisargikaBala => 'Naisargika bala';

  @override
  String get drikBala => 'Drik bala';

  @override
  String get totalVirupas => 'Total (virupas)';

  @override
  String get totalRupas => 'Total (rupas)';

  @override
  String get requiredRupas => 'Required (rupas)';

  @override
  String get strengthRatio => 'Ratio';

  @override
  String get strengthRank => 'Rank';

  @override
  String get shadbalaNote =>
      'Values in virupas (60 = 1 rupa), per BPHS ch. 27 as computed by B.V. Raman. Ratio ≥ 1 means the planet meets its required strength.';

  @override
  String get bhavaLordStrength => 'Lord\'s shadbala';

  @override
  String get bhavaDig => 'Dig';

  @override
  String get bhavaDrishti => 'Drishti';

  @override
  String get bhavaNote =>
      'Bhava bala = lord\'s shadbala + directional strength + aspects on the bhava madhya (virupas).';

  @override
  String get showSavOnChart => 'Show SAV bindus in each house';

  @override
  String get tabKp => 'KP';

  @override
  String get kpAyanamsaSetting => 'KP ayanamsa';

  @override
  String get kpPlanets => 'Planets';

  @override
  String get kpCusps => 'Cusps';

  @override
  String get kpSignif => 'Significations';

  @override
  String get kpRuling => 'Ruling planets';

  @override
  String get kpHorary => 'Horary';

  @override
  String get colSignLord => 'Sign';

  @override
  String get colSubSub => 'Sub-sub';

  @override
  String get colHouse => 'House';

  @override
  String get colL1 => 'Star lord occ.';

  @override
  String get colL2 => 'Occupies';

  @override
  String get colL3 => 'Star lord owns';

  @override
  String get colL4 => 'Owns';

  @override
  String get colAllHouses => 'All';

  @override
  String get houseSignificators => 'House significators';

  @override
  String get colSignificators => 'Planets';

  @override
  String get kpSignifNote =>
      'L1 houses occupied by the star lord, L2 occupied by the planet, L3 owned by the star lord, L4 owned by the planet (Placidus cusps). + = no planet in its stars, or in its own star.';

  @override
  String get rpAtBirth => 'At birth';

  @override
  String get rpNow => 'Now (at birth place)';

  @override
  String get refresh => 'Refresh';

  @override
  String get rpDayLord => 'Day lord';

  @override
  String get rpAscSign => 'Lagna sign lord';

  @override
  String get rpAscStar => 'Lagna star lord';

  @override
  String get rpAscSub => 'Lagna sub lord';

  @override
  String get rpMoonSign => 'Moon sign lord';

  @override
  String get rpMoonStar => 'Moon star lord';

  @override
  String get rpMoonSub => 'Moon sub lord';

  @override
  String get horaryNumber => 'Horary number (1–249)';

  @override
  String get horaryHint =>
      'Cusps for the moment today when the lagna reaches the start of this number; planets as of now, at the birth place.';

  @override
  String get horaryCast => 'Cast horary chart';

  @override
  String horaryAsc(Object degree) {
    return 'Lagna $degree';
  }

  @override
  String get invalidHorary => 'Enter a number from 1 to 249';

  @override
  String get kpNadi => 'Nadi';

  @override
  String get kp4Step => '4-step';

  @override
  String get kpCil => 'CIL';

  @override
  String get nadiNote =>
      'Nakshatra Nadi: houses occupied and owned; Rahu/Ketu also take their sign lord, star lord, and conjunct and aspecting planets.';

  @override
  String get rowPlanet => 'Planet';

  @override
  String get rowStarLord => 'Star lord';

  @override
  String get rowSubLord => 'Sub lord';

  @override
  String get rowSubStar => 'Star lord of sub lord';

  @override
  String get fourStepNote =>
      'Each step shows the lord and its Nakshatra Nadi houses.';

  @override
  String get colT1 => 'T1';

  @override
  String get colT3 => 'T3';

  @override
  String get colT4 => 'T4';

  @override
  String get cilNote =>
      'Cuspal interlinks (sub), as in AstroSage. T1: cusps whose sub lord is the star or sub lord of this cusp\'s sub lord. T3: cusps whose sub lord has this sub lord as star lord. T4: house occupied by the sub lord\'s star lord.';

  @override
  String get tabYogas => 'Yogas';

  @override
  String get secYogas => 'Yogas & doshas';

  @override
  String get secSadeSati => 'Sade Sati';

  @override
  String get secAvastha => 'Avastha';

  @override
  String get secUpagraha => 'Upagraha';

  @override
  String get secArudha => 'Arudha';

  @override
  String get secNavatara => 'Navatara';

  @override
  String get present => 'Present';

  @override
  String get absent => 'Absent';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get showAbsent => 'Show absent ones';

  @override
  String mangalFrom(Object ref, Object house) {
    return 'from $ref: house $house';
  }

  @override
  String get refLagna => 'lagna';

  @override
  String get refMoon => 'Moon';

  @override
  String get refVenus => 'Venus';

  @override
  String get cancelMarsStrong => 'Mars in own/exalted sign';

  @override
  String get cancelWithJupiter => 'Mars with Jupiter';

  @override
  String get cancelWithMoon => 'Mars with Moon';

  @override
  String cancelSignException(Object house) {
    return 'Mars in a sign that cancels it in house $house';
  }

  @override
  String kaalSarpType(Object name) {
    return 'Type: $name';
  }

  @override
  String get colYoga => 'Yoga / dosha';

  @override
  String get colResult => 'Result';

  @override
  String get sadeSatiNote =>
      'Saturn in the 12th, 1st or 2nd from the Moon sign is Sade Sati; in the 4th or 8th, Small Panoti (Dhaiya). Retrograde returns are listed separately.';

  @override
  String get colKind => 'Period';

  @override
  String get colPhase => 'Phase';

  @override
  String get sadeSatiKind => 'Sade Sati';

  @override
  String get smallPanoti => 'Small Panoti';

  @override
  String get phaseRising => 'Rising';

  @override
  String get phasePeak => 'Peak';

  @override
  String get phaseSetting => 'Setting';

  @override
  String get runningNow => 'running now';

  @override
  String get colBaladi => 'Baladi';

  @override
  String get colJagratadi => 'Jagratadi';

  @override
  String get colDeeptadi => 'Deeptadi';

  @override
  String get avasthaNote =>
      'Baladi and Jagratadi by degrees (reversed in even signs); Deeptadi by dignity, Kopa if combust.';

  @override
  String get upagrahaNote =>
      'Gulika = lagna at the start of Saturn\'s part of the day/night; Maandi = at its middle (BPHS). Other software may use a different rule.';

  @override
  String get arudhaNote => 'A1 = Arudha Lagna (AL), A12 = Upapada (UL).';

  @override
  String get colTara => 'Tara';

  @override
  String colCycle(Object n) {
    return 'Cycle $n';
  }

  @override
  String get panchang => 'Panchang';

  @override
  String get choosePanchangPlace => 'Choose a place for the panchang';

  @override
  String get changePlace => 'Change place';

  @override
  String get secToday => 'Day';

  @override
  String get secHora => 'Hora';

  @override
  String get secChogadia => 'Chogadia';

  @override
  String get secMuhurta => 'Muhurta';

  @override
  String get secLagnaTable => 'Lagna table';

  @override
  String get secPanchakBhadra => 'Panchak & Bhadra';

  @override
  String get secVrat => 'Vrat';

  @override
  String untilTime(Object time) {
    return 'until $time';
  }

  @override
  String thenNext(Object name) {
    return 'then $name';
  }

  @override
  String get moonrise => 'Moonrise';

  @override
  String get moonset => 'Moonset';

  @override
  String get noRiseSet => 'none today';

  @override
  String get paksha => 'Paksha';

  @override
  String get monthAmanta => 'Month (amanta)';

  @override
  String get monthPurnimanta => 'Month (purnimanta)';

  @override
  String get adhikaPrefix => 'Adhika';

  @override
  String get samvat => 'Samvat';

  @override
  String samvatValue(Object v, Object s) {
    return 'Vikram $v · Shaka $s';
  }

  @override
  String get sunSign => 'Sun sign';

  @override
  String get moonSign => 'Moon sign';

  @override
  String get rightNow => 'Right now';

  @override
  String get currentHora => 'Hora';

  @override
  String get currentChogadia => 'Chogadia';

  @override
  String get currentLagna => 'Lagna';

  @override
  String get currentMuhurta => 'Muhurta';

  @override
  String lagnaNature(Object sign, Object nature) {
    return '$sign ($nature)';
  }

  @override
  String get movable => 'movable';

  @override
  String get fixed => 'fixed';

  @override
  String get dual => 'dual';

  @override
  String get kaalsTitle => 'Inauspicious & auspicious periods';

  @override
  String get dayPart => 'Day';

  @override
  String get nightPart => 'Night';

  @override
  String get colTime => 'Time';

  @override
  String get good => 'good';

  @override
  String get bad => 'avoid';

  @override
  String get panchakTitle => 'Panchak this month';

  @override
  String get bhadraTitle => 'Bhadra this month';

  @override
  String get nonePeriod => 'None';

  @override
  String vratTitle(Object year) {
    return 'Vrat dates $year';
  }

  @override
  String get vratNote =>
      'Smarta rules: Ekadashi, Purnima, Amavasya by the tithi at sunrise; Pradosh at sunset; Sankashti at moonrise; Shivaratri at midnight.';

  @override
  String get allVrats => 'All';

  @override
  String get computing => 'Calculating…';

  @override
  String get matching => 'Matching';

  @override
  String get boy => 'Boy';

  @override
  String get girl => 'Girl';

  @override
  String get chooseChart => 'Choose a saved chart';

  @override
  String get needTwoCharts => 'Save at least two charts to match them.';

  @override
  String get ashtakoota => 'Ashtakoota (Guna Milan)';

  @override
  String get colKoota => 'Koota';

  @override
  String get colMax => 'Max';

  @override
  String get colObtained => 'Got';

  @override
  String totalGunas(Object got) {
    return 'Total: $got / 36';
  }

  @override
  String get verdictGood => 'Good match (18 or more)';

  @override
  String get verdictPoor => 'Below 18: not recommended by the rule';

  @override
  String get nadiDosha => 'Nadi dosha';

  @override
  String get bhakootDosha => 'Bhakoot dosha';

  @override
  String doshaCancelled(Object dosha) {
    return '$dosha present but cancelled by a classical exception';
  }

  @override
  String doshaPresent(Object dosha) {
    return '$dosha present';
  }

  @override
  String get mangalTitle => 'Mangal dosha';

  @override
  String get mangalBoth => 'Both or neither are manglik: compatible';

  @override
  String get mangalOne =>
      'Only one is manglik: needs remedies or a cancelling factor';

  @override
  String get poruthamTitle => '10 Porutham (South Indian)';

  @override
  String get colRajju => 'Rajju';

  @override
  String get resultGood => 'Good';

  @override
  String get resultAverage => 'Average';

  @override
  String get resultBad => 'Not good';

  @override
  String poruthamCount(Object n) {
    return '$n of 10 agree';
  }

  @override
  String get matchingNote =>
      'Ashtakoota per Muhurta Chintamani. Counts are from the Moon\'s sign and nakshatra. Cancellations are shown as notes; the score is not changed.';

  @override
  String get tabTransit => 'Transit';

  @override
  String get tabVarshphal => 'Varshphal';

  @override
  String varshaYear(Object from, Object to, Object age) {
    return 'Year $from–$to · age $age';
  }

  @override
  String get varshaPravesh => 'Varsha pravesh';

  @override
  String get varshaKundli => 'Varsha kundli';

  @override
  String get varshaLagna => 'Varsha lagna';

  @override
  String get dayOrNight => 'Day / night';

  @override
  String get dayWord => 'Day';

  @override
  String get nightWord => 'Night';

  @override
  String get muntha => 'Muntha';

  @override
  String munthaValue(Object sign, Object house, Object lord) {
    return '$sign · house $house · lord $lord';
  }

  @override
  String get panchadhikari => 'Panchadhikari (five office-holders of the year)';

  @override
  String get officeMunthesh => 'Munthesh (lord of Muntha)';

  @override
  String get officeJanmaLagnesh => 'Janma lagnesh';

  @override
  String get officeVarshaLagnesh => 'Varsha lagnesh';

  @override
  String get officeTriRashiPati => 'Tri-rashi pati';

  @override
  String get officeDinaRatriPati => 'Dina-ratri pati';

  @override
  String get muddaDasha => 'Mudda dasha';

  @override
  String get muddaHint =>
      'Tap a period to see its antardashas (Vimshottari order, sized to this year).';

  @override
  String get varshphalNote =>
      'Tajik annual chart for the moment the Sun returns to its birth longitude, cast at the birth place. The year lord (Varshesh), Tajik yogas and sahams are not calculated yet.';

  @override
  String transitOn(Object date) {
    return 'Transits on $date';
  }

  @override
  String get stepDay => 'Day';

  @override
  String get stepMonth => 'Month';

  @override
  String get stepYear => 'Year';

  @override
  String get transitChartTitle => 'Transit on natal';

  @override
  String get transitNote =>
      'Inner ring: natal planets. Outer labels marked ▸ are transiting planets.';

  @override
  String get colFromLagna => 'From lagna';

  @override
  String get colFromMoon => 'From Moon';

  @override
  String get colSav => 'SAV';

  @override
  String get colBav => 'BAV';

  @override
  String get colGochara => 'Gochara';

  @override
  String get gocharaGood => 'Good';

  @override
  String gocharaVedha(Object planet) {
    return 'Good, but vedha by $planet';
  }

  @override
  String get gocharaBad => 'Unfavourable';

  @override
  String get gocharaNote =>
      'Gochara from the natal Moon (Phaladeepika 26) with vedha; SAV ≥ 28 in a sign supports good results.';

  @override
  String get transitSearch => 'Transit search';

  @override
  String get searchPlanet => 'Planet';

  @override
  String get searchTarget => 'Over';

  @override
  String searchYears(Object n) {
    return 'Next $n years';
  }

  @override
  String get searchRun => 'Search';

  @override
  String get targetSigns => 'Sign changes';

  @override
  String targetNatal(Object planet) {
    return 'Natal $planet';
  }

  @override
  String get targetLagna => 'Natal lagna';

  @override
  String eventEnters(Object sign) {
    return 'enters $sign';
  }

  @override
  String get eventOver => 'exact over target';

  @override
  String get retroMark => '(R)';

  @override
  String get noEvents => 'No events in this period.';

  @override
  String get goToDate => 'Show';

  @override
  String get reportTitle => 'Janam Kundli';

  @override
  String get reportCharts => 'Birth charts';

  @override
  String reportPage(String page, String total) {
    return 'Page $page of $total';
  }

  @override
  String reportPreparedOn(String date) {
    return 'Prepared on $date';
  }

  @override
  String reportRunning(String path, String date) {
    return 'Running now: $path (until $date)';
  }

  @override
  String get pdfKundli => 'PDF kundli';

  @override
  String get reportInclude => 'Include';

  @override
  String get reportLanguage => 'Report language';

  @override
  String get makePdf => 'Make PDF';

  @override
  String get makingPdf => 'Making the PDF…';

  @override
  String reportReady(String pages, String seconds) {
    return '$pages pages · made in $seconds s';
  }

  @override
  String get sharePdf => 'Share';

  @override
  String get printPdf => 'Print';

  @override
  String reportFailed(String error) {
    return 'Could not make the PDF: $error';
  }

  @override
  String get letterhead => 'Letterhead (PDF)';

  @override
  String get letterheadHint =>
      'Printed at the top of every page of the PDF kundli.';

  @override
  String get letterheadMissing =>
      'Your letterhead is empty. Add your name, phone and logo in Settings → Letterhead.';

  @override
  String get lhName => 'Your name';

  @override
  String get lhTitle => 'Title line (e.g. Vedic Astrologer)';

  @override
  String get lhPhone => 'Phone';

  @override
  String get lhAddress => 'Address';

  @override
  String get lhLogo => 'Logo';

  @override
  String get chooseLogo => 'Choose logo';

  @override
  String get removeLogo => 'Remove logo';

  @override
  String get saved => 'Saved';

  @override
  String get saveAction => 'Save';

  @override
  String get ashtakavargaShort => 'Ashtakavarga';

  @override
  String get clients => 'Clients';

  @override
  String get appointments => 'Appointments';

  @override
  String get client => 'Client';

  @override
  String get newClient => 'New client';

  @override
  String get editClient => 'Edit client';

  @override
  String get searchClients => 'Search name, phone or notes';

  @override
  String get noClientsYet => 'No clients yet. Add one with New client.';

  @override
  String noClientMatches(String query) {
    return 'No client matches \"$query\".';
  }

  @override
  String get clientNotFound => 'Client not found.';

  @override
  String chartCount(String n) {
    return '$n charts';
  }

  @override
  String dueAmount(String amount) {
    return 'Due $amount';
  }

  @override
  String paidTotal(String amount) {
    return 'Paid $amount';
  }

  @override
  String get city => 'City';

  @override
  String get clientNotes => 'Notes';

  @override
  String get nameRequired => 'Enter a name';

  @override
  String get deleteClientTitle => 'Delete client?';

  @override
  String deleteClientBody(String name) {
    return '$name will be removed. Their charts and consultations stay, without the link.';
  }

  @override
  String get call => 'Call';

  @override
  String get familyCharts => 'Family charts';

  @override
  String get noFamilyCharts => 'No charts linked yet. Use + to add one.';

  @override
  String get newChartForClient => 'New chart';

  @override
  String get linkChart => 'Link a saved chart';

  @override
  String get relationTitle => 'Relation to the client';

  @override
  String get changeRelation => 'Change relation';

  @override
  String get unlinkChart => 'Remove from client';

  @override
  String get relSelf => 'Self';

  @override
  String get relSpouse => 'Spouse';

  @override
  String get relSon => 'Son';

  @override
  String get relDaughter => 'Daughter';

  @override
  String get relFather => 'Father';

  @override
  String get relMother => 'Mother';

  @override
  String get relBrother => 'Brother';

  @override
  String get relSister => 'Sister';

  @override
  String get relOther => 'Other';

  @override
  String get consultations => 'Consultations';

  @override
  String get noConsultations => 'No consultations yet.';

  @override
  String get reportsSent => 'PDF kundlis sent';

  @override
  String pagesCount(String n) {
    return '$n pages';
  }

  @override
  String get newAppointment => 'New appointment';

  @override
  String get editAppointment => 'Appointment';

  @override
  String get noAppointments => 'Nothing here.';

  @override
  String get noAppointmentsToday => 'No appointments today.';

  @override
  String get followUpsThisWeek => 'Follow-ups this week';

  @override
  String get noFollowUps => 'No follow-ups due.';

  @override
  String get viewToday => 'Today';

  @override
  String get viewUpcoming => 'Upcoming';

  @override
  String get viewPast => 'Past';

  @override
  String get viewUnpaid => 'Unpaid';

  @override
  String get totalUnpaid => 'Total unpaid';

  @override
  String get nothingUnpaid => 'All fees are paid.';

  @override
  String get statusScheduled => 'Booked';

  @override
  String get statusDone => 'Done';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusMissed => 'Missed';

  @override
  String get markDone => 'Mark done';

  @override
  String get markPaid => 'Mark paid';

  @override
  String get markMissed => 'Mark missed';

  @override
  String get markCancelled => 'Cancel';

  @override
  String get noClient => '— No client (walk-in) —';

  @override
  String get walkInName => 'Name';

  @override
  String get topic => 'Topic (optional)';

  @override
  String get needClientOrName => 'Choose a client or type a name.';

  @override
  String minutesShort(String n) {
    return '$n min';
  }

  @override
  String get remindMe => 'Remind me';

  @override
  String get remindMeHint =>
      '30 minutes before, and at 10 am on the follow-up day';

  @override
  String get sessionNotes => 'Consultation notes';

  @override
  String get sessionNotesHint =>
      'Questions asked, what you saw in the chart, remedies advised…';

  @override
  String get fee => 'Fee';

  @override
  String get paid => 'Paid';

  @override
  String get followUpOn => 'Follow up on';

  @override
  String get deleteAppointmentTitle => 'Delete this appointment?';

  @override
  String get remindersChannel => 'Appointment reminders';

  @override
  String appointmentReminder(String who) {
    return 'Appointment: $who';
  }

  @override
  String followUpReminder(String who) {
    return 'Follow up with $who';
  }

  @override
  String get backup => 'Backup';

  @override
  String get backupSettingsHint =>
      'Save everything to Google Drive, or restore';

  @override
  String get backupIntro =>
      'A backup is one file with all charts, clients, consultations, settings and your logo. Keep it on Google Drive so nothing is lost if the phone is lost or changed.';

  @override
  String get neverBackedUp => 'No backup made yet on this phone.';

  @override
  String lastBackup(String when) {
    return 'Last backup: $when';
  }

  @override
  String get backupNow => 'Back up now';

  @override
  String get backupHint =>
      'Then choose Drive (Save to Drive), WhatsApp or email in the share sheet.';

  @override
  String get backupShareText => 'Astro app backup';

  @override
  String get restoreFromFile => 'Restore from a backup file';

  @override
  String get restoreHint =>
      'Pick a backup .zip (from Drive or the phone). Everything on this phone is replaced by the backup.';

  @override
  String get restoreTitle => 'Restore this backup?';

  @override
  String restoreBody(
    String when,
    String charts,
    String clients,
    String appointments,
  ) {
    return 'Made on $when: $charts charts, $clients clients, $appointments appointments.\n\nEverything now on this phone will be replaced.';
  }

  @override
  String get restoreAction => 'Restore';

  @override
  String get notABackup => 'That file is not a backup from this app.';

  @override
  String get backupTooNew =>
      'This backup is from a newer version of the app. Update the app first.';

  @override
  String backupFailed(String error) {
    return 'Backup failed: $error';
  }

  @override
  String get dashaSystem => 'Dasha system';

  @override
  String get dashaApplies => 'applies to this chart';

  @override
  String get dashaNotApplies =>
      'does not apply to this chart (shown for reference)';

  @override
  String get dashaApplyUnknown => 'check by hand';

  @override
  String get otherDashas => 'Other dashas';

  @override
  String get otherDashasNote =>
      'Ashtottari is always shown; the conditional dashas only when their BPHS condition holds for this chart.';

  @override
  String get auspiciousTimings => 'Auspicious timings';

  @override
  String get inauspiciousTimings => 'Inauspicious timings';

  @override
  String get anandadiTitle => 'Anandadi yoga';

  @override
  String get nivasTitle => 'Nivas & Shool';

  @override
  String get homahutiLabel => 'Homahuti';

  @override
  String get dishaShoolLabel => 'Disha Shool';

  @override
  String get rahuVasaLabel => 'Rahu Vasa';

  @override
  String get agnivasaLabel => 'Agnivasa';

  @override
  String get bhadravasaLabel => 'Bhadravasa';

  @override
  String get chandraVasaLabel => 'Chandra Vasa';

  @override
  String get shivavasaLabel => 'Shivavasa';

  @override
  String get otherCalendars => 'Other calendars & epoch';

  @override
  String get kaliyugaLabel => 'Kaliyuga';

  @override
  String get kaliAharganaLabel => 'Kali Ahargana';

  @override
  String get rataDieLabel => 'Rata Die';

  @override
  String get mjdLabel => 'Modified Julian day';

  @override
  String get julianDateLabel => 'Julian date';

  @override
  String get nationalCivilDateLabel => 'National civil date';

  @override
  String yearsValue(String n) {
    return '$n years';
  }

  @override
  String daysValue(String n) {
    return '$n days';
  }

  @override
  String get rituTitle => 'Ritu & Ayana';

  @override
  String get drikRituLabel => 'Drik ritu';

  @override
  String get vedicRituLabel => 'Vedic ritu';

  @override
  String get drikAyanaLabel => 'Drik ayana';

  @override
  String get vedicAyanaLabel => 'Vedic ayana';

  @override
  String get uttarayana => 'Uttarayana';

  @override
  String get dakshinayana => 'Dakshinayana';

  @override
  String get madhyahnaLabel => 'Madhyahna';

  @override
  String get dinamanaLabel => 'Dinamana';

  @override
  String get ratrimanaLabel => 'Ratrimana';

  @override
  String get samvatTitle => 'Samvat';

  @override
  String get pravishteLabel => 'Pravishte / Gate';

  @override
  String get shakaSamvatLabel => 'Shaka Samvat';

  @override
  String get vikramSamvatLabel => 'Vikram Samvat';

  @override
  String get gujaratiSamvatLabel => 'Gujarati Samvat';

  @override
  String get suryaNakshatraLabel => 'Surya nakshatra';

  @override
  String get baanaLabel => 'Baana';

  @override
  String fromTime(String time) {
    return 'from $time';
  }

  @override
  String get secGowri => 'Gowri';

  @override
  String get secPanchakaRahita => 'Panchaka Rahita';

  @override
  String get secBala => 'Chandra / Tara bala';

  @override
  String get shubhaMuhurta => 'Shubha muhurta';

  @override
  String panchakaName(String name) {
    return '$name Panchaka';
  }

  @override
  String get dayHalf => 'Day';

  @override
  String get nightHalf => 'Night';

  @override
  String get chandrabalamTitle => 'Chandrabalam (12 rashis)';

  @override
  String get tarabalamTitle => 'Tarabalam (27 nakshatras)';

  @override
  String get panchakaRahitaNote =>
      '(tithi + weekday + nakshatra + lagna) ÷ 9: remainder 1 Mrityu, 2 Agni, 4 Raja, 6 Chora, 8 Roga; others are Shubha.';

  @override
  String get ahoratri => 'all day and night';

  @override
  String get lahiriNote => 'Ayanamsa';

  @override
  String get bhadraLabel => 'Bhadra';

  @override
  String get tamilYogaLabel => 'Tamil yoga';

  @override
  String get jeevanamaLabel => 'Jeevanama';

  @override
  String get netramaLabel => 'Netrama';

  @override
  String get kumbhaChakraLabel => 'Kumbha Chakra';

  @override
  String mantriMandalaTitle(String year) {
    return 'Mantri Mandala of Vikram $year';
  }

  @override
  String get brihaspatiSamvatsaraLabel => 'Brihaspati samvatsara';

  @override
  String get secFestivals => 'Festivals';

  @override
  String get secEclipses => 'Eclipses';

  @override
  String festivalsTitle(String year) {
    return 'Festivals of $year';
  }

  @override
  String get festivalsNote =>
      'Dates by the tithi at the right time of day (sunrise, midday, afternoon, pradosh, midnight or moonrise), for this place. Tap a festival to open its day.';

  @override
  String eclipsesTitle(String year) {
    return 'Eclipses of $year';
  }

  @override
  String get eclipseMaximum => 'Greatest eclipse';

  @override
  String get eclipseVisibility => 'Here';

  @override
  String get eclipseNotVisible => 'not visible';

  @override
  String get eclipseVisibleFrom => 'Visible';

  @override
  String get eclipseRisesEclipsed => 'Rises eclipsed';

  @override
  String get eclipseSetsEclipsed => 'Sets eclipsed';

  @override
  String get eclipseMagnitude => 'Magnitude';

  @override
  String get sutakLabel => 'Sutak';

  @override
  String get noSutak => 'none (penumbral)';

  @override
  String get sutakKidsLabel => 'Sutak for children, the old and sick';

  @override
  String get eclipseNote =>
      'Sutak: 12 hours before a solar eclipse, 9 hours before a lunar one, until it ends; only where the eclipse is visible.';

  @override
  String get nakshatraShoolLabel => 'Nakshatra Shool';

  @override
  String get nationalNirayanaDateLabel => 'National nirayana date';

  @override
  String get uiLookSetting => 'Look';

  @override
  String get uiLookSaffron => 'Saffron (almanac)';

  @override
  String get uiLookNight => 'Night (dark)';

  @override
  String vikramSamvatLine(String year) {
    return '$year Vikram Samvat';
  }
}
