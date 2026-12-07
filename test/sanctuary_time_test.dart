import 'package:flutter_test/flutter_test.dart';
import 'package:hikaru/features/sanctuary/application/sanctuary_time_tracker.dart';
import 'package:hikaru/features/sanctuary/domain/sanctuary_clock.dart';

SanctuaryObservation _seen({
  bool foreground = true,
  SanctuaryStop? route,
  bool merkabaPlaying = false,
  bool facialPlaying = false,
  bool bodyPlaying = false,
  bool crystalPlaying = false,
}) {
  return SanctuaryObservation(
    foreground: foreground,
    route: route,
    merkabaPlaying: merkabaPlaying,
    facialPlaying: facialPlaying,
    bodyPlaying: bodyPlaying,
    crystalPlaying: crystalPlaying,
  );
}

void main() {
  final start = DateTime.utc(2026, 12, 4, 15);

  test('merkaba counts only while playing in the foreground', () {
    final clock = SanctuaryClock();
    clock.apply(
      start,
      _seen(route: SanctuaryStop.merkaba, merkabaPlaying: true),
    );
    expect(
      clock.apply(
        start.add(const Duration(seconds: 10)),
        _seen(route: SanctuaryStop.merkaba, merkabaPlaying: true),
      ),
      isEmpty,
    );
    // Background does not count, even if the playing flag is still set.
    clock.apply(
      start.add(const Duration(seconds: 10)),
      _seen(
        foreground: false,
        route: SanctuaryStop.merkaba,
        merkabaPlaying: true,
      ),
    );
    clock.apply(
      start.add(const Duration(seconds: 20)),
      _seen(
        foreground: false,
        route: SanctuaryStop.merkaba,
        merkabaPlaying: true,
      ),
    );
    clock.apply(
      start.add(const Duration(seconds: 20)),
      _seen(route: SanctuaryStop.merkaba, merkabaPlaying: true),
    );
    final closed = clock.apply(start.add(const Duration(seconds: 30)), _seen());
    expect(closed, hasLength(1));
    expect(closed.single.sanctuary, SanctuaryStop.merkaba);
    expect(closed.single.activeMs, 20000);
    expect(closed.single.localDate, '2026-12-04');
  });

  test('massage counts only while its video is playing', () {
    final clock = SanctuaryClock();
    clock.apply(start, _seen(route: SanctuaryStop.facial));
    clock.apply(
      start.add(const Duration(seconds: 4)),
      _seen(route: SanctuaryStop.facial, facialPlaying: true),
    );
    clock.apply(
      start.add(const Duration(seconds: 9)),
      _seen(route: SanctuaryStop.facial),
    );
    // A paused video does not count in the background either.
    clock.apply(
      start.add(const Duration(seconds: 20)),
      _seen(foreground: false, route: SanctuaryStop.facial),
    );
    // Playing in the background does count: the rule is the video, not the screen.
    clock.apply(
      start.add(const Duration(seconds: 21)),
      _seen(
        foreground: false,
        route: SanctuaryStop.facial,
        facialPlaying: true,
      ),
    );
    final closed = clock.apply(
      start.add(const Duration(seconds: 24)),
      _seen(foreground: false),
    );
    expect(closed.single.activeMs, 8000);
    expect(closed.single.sanctuary, SanctuaryStop.facial);
  });

  test('crystal keeps counting while the screen is locked', () {
    final clock = SanctuaryClock();
    clock.apply(
      start,
      _seen(route: SanctuaryStop.crystal, crystalPlaying: true),
    );
    clock.apply(
      start.add(const Duration(minutes: 2)),
      _seen(
        foreground: false,
        route: SanctuaryStop.crystal,
        crystalPlaying: true,
      ),
    );
    final closed = clock.apply(
      start.add(const Duration(minutes: 5)),
      _seen(foreground: false),
    );
    expect(closed.single.sanctuary, SanctuaryStop.crystal);
    expect(closed.single.activeMs, const Duration(minutes: 5).inMilliseconds);
  });

  test('a pause stays inside one visit and a zero visit is dropped', () {
    final clock = SanctuaryClock();
    clock.apply(start, _seen(route: SanctuaryStop.body));
    final closed = clock.apply(start.add(const Duration(minutes: 3)), _seen());
    expect(closed, isEmpty);
    expect(clock.open, isNull);
  });

  test('a backward clock jump does not add time', () {
    final clock = SanctuaryClock();
    clock.apply(
      start,
      _seen(route: SanctuaryStop.merkaba, merkabaPlaying: true),
    );
    clock.apply(
      start.add(const Duration(seconds: 8)),
      _seen(route: SanctuaryStop.merkaba, merkabaPlaying: true),
    );
    final closed = clock.apply(start.add(const Duration(seconds: 3)), _seen());
    expect(closed.single.activeMs, 8000);
  });

  test('a dangling visit closes at its last sample', () {
    final open = OpenSanctuaryVisit(
      sanctuary: SanctuaryStop.crystal,
      enteredAt: start,
      activeMs: 40000,
      accruing: true,
      lastAt: start.add(const Duration(seconds: 40)),
    );
    final closed = closeDanglingVisit(open);
    expect(closed!.exitedAt, open.lastAt);
    expect(closed.activeMs, 40000);
    expect(
      closeDanglingVisit(
        OpenSanctuaryVisit(
          sanctuary: SanctuaryStop.merkaba,
          enteredAt: start,
          activeMs: 0,
          accruing: false,
          lastAt: start,
        ),
      ),
      isNull,
    );
  });

  test('only the four cycle stops map from a route', () {
    expect(sanctuaryStopForPath('/home/merkaba'), SanctuaryStop.merkaba);
    expect(
      sanctuaryStopForPath('/home/merkaba?cycle=1'),
      SanctuaryStop.merkaba,
    );
    expect(sanctuaryStopForPath('/home/ritual-face'), SanctuaryStop.facial);
    expect(sanctuaryStopForPath('/home/ritual-body'), SanctuaryStop.body);
    expect(
      sanctuaryStopForPath('/resonance-chamber/jade'),
      SanctuaryStop.crystal,
    );
    expect(sanctuaryStopForPath('/resonance-chamber/jade/library'), isNull);
    expect(sanctuaryStopForPath('/resonance-chamber'), isNull);
    expect(sanctuaryStopForPath('/home/four-temples'), isNull);
    expect(sanctuaryStopForPath('/home/library'), isNull);
    expect(sanctuaryStopForPath('/sanctuary'), isNull);
  });
}
