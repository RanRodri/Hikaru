import 'dart:async';
import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/router/app_routes.dart';
import '../data/sanctuary_visit_gateway.dart';
import '../data/sanctuary_visit_store.dart';
import '../domain/sanctuary_clock.dart';

/// How often an open, counting visit is saved. A kill after that loses at
/// most this much, and the next launch does not add the missing gap.
const Duration sanctuaryVisitHeartbeat = Duration(seconds: 15);

/// Which cycle stop [path] is, or null for every other screen.
SanctuaryStop? sanctuaryStopForPath(String path) {
  final location = Uri.parse(path.startsWith('/') ? path : '/$path').path;
  if (location == AppRoutes.merkaba) return SanctuaryStop.merkaba;
  if (location == AppRoutes.ritualFace) return SanctuaryStop.facial;
  if (location == AppRoutes.ritualBody) return SanctuaryStop.body;
  final crystalPrefix = '${AppRoutes.resonanceChamber}/';
  if (location.startsWith(crystalPrefix)) {
    final rest = location.substring(crystalPrefix.length);
    // The crystal guide is /resonance-chamber/<id>/library, not the player.
    if (rest.isNotEmpty && !rest.contains('/')) return SanctuaryStop.crystal;
  }
  return null;
}

/// One tracker for the four sanctuary stops.
///
/// It follows the visible route and the app lifecycle, and each stop reports
/// when its own playback is running. Finished visits wait in
/// [SanctuaryVisitStore] until [SanctuaryVisitGateway] accepts them.
class SanctuaryTimeTracker {
  SanctuaryTimeTracker({
    required SanctuaryVisitStore store,
    required SanctuaryVisitGateway gateway,
    DateTime Function()? now,
    this.heartbeat = sanctuaryVisitHeartbeat,
  }) : _store = store,
       _gateway = gateway,
       _now = now ?? DateTime.now;

  final SanctuaryVisitStore _store;
  final SanctuaryVisitGateway _gateway;
  final DateTime Function() _now;
  final Duration heartbeat;

  final SanctuaryClock _clock = SanctuaryClock();
  final Map<SanctuaryStop, bool> _playing = {
    for (final stop in SanctuaryStop.values) stop: false,
  };

  GoRouter? _router;
  Timer? _timer;
  bool _foreground = true;
  bool _recovered = false;
  SanctuaryStop? _route;
  bool _flushing = false;
  Future<void> _writes = Future<void>.value();

  void attach(GoRouter router) {
    if (_router != null) return;
    _router = router;
    router.routerDelegate.addListener(_handleRoute);
    _handleRoute();
    _timer = Timer.periodic(heartbeat, (_) => _sample());
  }

  void setForeground(bool foreground) {
    if (_foreground == foreground) return;
    _foreground = foreground;
    _sample();
  }

  void setPlaying(SanctuaryStop stop, bool playing) {
    if (_playing[stop] == playing) return;
    _playing[stop] = playing;
    _sample();
  }

  /// Closes a visit the last process never finished, without the time since.
  Future<void> recover() {
    return _serialized(() async {
      if (_recovered) return;
      try {
        final dangling = await _store.readOpen();
        await _store.writeOpen(null);
        final closed = dangling == null ? null : closeDanglingVisit(dangling);
        if (closed != null) {
          final queue = await _store.readQueue();
          await _store.writeQueue([...queue, closed]);
        }
        await flush();
      } finally {
        _recovered = true;
      }
    });
  }

  /// Store reads and writes run one at a time so two closes cannot drop a visit.
  Future<void> _serialized(Future<void> Function() action) {
    final run = _writes.then((_) => action());
    _writes = run.catchError((Object error, StackTrace stackTrace) {
      log(
        'Sanctuary visit was not saved',
        name: 'hikaru.sanctuary',
        error: error,
        stackTrace: stackTrace,
      );
    });
    return run;
  }

  void _handleRoute() {
    final router = _router;
    if (router == null) return;
    _route = sanctuaryStopForPath(
      router.routerDelegate.currentConfiguration.uri.path,
    );
    _sample();
  }

  void _sample() {
    if (!_recovered) return;
    final closed = _clock.apply(_now(), _observation);
    final open = _clock.open;
    unawaited(_serialized(() => _remember(open, closed)));
  }

  SanctuaryObservation get _observation => SanctuaryObservation(
    foreground: _foreground,
    route: _route,
    merkabaPlaying: _playing[SanctuaryStop.merkaba] ?? false,
    facialPlaying: _playing[SanctuaryStop.facial] ?? false,
    bodyPlaying: _playing[SanctuaryStop.body] ?? false,
    crystalPlaying: _playing[SanctuaryStop.crystal] ?? false,
  );

  Future<void> _remember(
    OpenSanctuaryVisit? open,
    List<SanctuaryVisitDraft> closed,
  ) async {
    await _store.writeOpen(open);
    if (closed.isNotEmpty) {
      final queue = await _store.readQueue();
      await _store.writeQueue([...queue, ...closed]);
      await flush();
    }
  }

  Future<void> flush() async {
    if (_flushing) return;
    _flushing = true;
    try {
      final queue = await _store.readQueue();
      if (queue.isEmpty) return;
      final remaining = <SanctuaryVisitDraft>[];
      var failed = false;
      for (final visit in queue) {
        if (failed) {
          remaining.add(visit);
          continue;
        }
        final stored = await _gateway.create(visit);
        if (!stored) {
          failed = true;
          remaining.add(visit);
        }
      }
      await _store.writeQueue(remaining);
    } finally {
      _flushing = false;
    }
  }

  void dispose() {
    _timer?.cancel();
    _router?.routerDelegate.removeListener(_handleRoute);
    _router = null;
  }
}

final sanctuaryTimeTrackerProvider = Provider<SanctuaryTimeTracker>((ref) {
  final tracker = SanctuaryTimeTracker(
    store: SharedPreferencesSanctuaryVisitStore(SharedPreferencesAsync()),
    gateway: const AmplifySanctuaryVisitGateway(),
  );
  ref.onDispose(tracker.dispose);
  return tracker;
});
