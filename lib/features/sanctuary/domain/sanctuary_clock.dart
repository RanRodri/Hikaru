/// The four stops of the sanctuary cycle, in the backend enum's names.
enum SanctuaryStop {
  merkaba('MERKABA'),
  facial('FACIAL'),
  body('BODY'),
  crystal('CRYSTAL');

  const SanctuaryStop(this.wire);

  final String wire;

  static SanctuaryStop? fromWire(String? value) {
    for (final stop in values) {
      if (stop.wire == value) return stop;
    }
    return null;
  }
}

/// What the app can see at one moment.
class SanctuaryObservation {
  const SanctuaryObservation({
    required this.foreground,
    required this.route,
    required this.merkabaPlaying,
    required this.facialPlaying,
    required this.bodyPlaying,
    required this.crystalPlaying,
  });

  final bool foreground;
  final SanctuaryStop? route;
  final bool merkabaPlaying;
  final bool facialPlaying;
  final bool bodyPlaying;
  final bool crystalPlaying;

  /// Whether [route] is accumulating time right now.
  ///
  /// Merkaba counts only while its session is playing and the app is in the
  /// foreground (the screen already pauses in the background). Massage counts
  /// only while its video is playing. Crystal counts while the frequency is
  /// playing, including with the screen locked.
  bool get accruing => switch (route) {
    SanctuaryStop.merkaba => foreground && merkabaPlaying,
    SanctuaryStop.facial => facialPlaying,
    SanctuaryStop.body => bodyPlaying,
    SanctuaryStop.crystal => crystalPlaying,
    null => false,
  };
}

/// A visit that is still open on this device.
class OpenSanctuaryVisit {
  const OpenSanctuaryVisit({
    required this.sanctuary,
    required this.enteredAt,
    required this.activeMs,
    required this.accruing,
    required this.lastAt,
  });

  final SanctuaryStop sanctuary;
  final DateTime enteredAt;
  final int activeMs;
  final bool accruing;
  final DateTime lastAt;

  OpenSanctuaryVisit copy({int? activeMs, bool? accruing, DateTime? lastAt}) {
    return OpenSanctuaryVisit(
      sanctuary: sanctuary,
      enteredAt: enteredAt,
      activeMs: activeMs ?? this.activeMs,
      accruing: accruing ?? this.accruing,
      lastAt: lastAt ?? this.lastAt,
    );
  }

  Map<String, Object?> toJson() => {
    'sanctuary': sanctuary.wire,
    'enteredAt': enteredAt.toUtc().toIso8601String(),
    'activeMs': activeMs,
    'accruing': accruing,
    'lastAt': lastAt.toUtc().toIso8601String(),
  };

  static OpenSanctuaryVisit? fromJson(Object? value) {
    if (value is! Map) return null;
    final sanctuary = SanctuaryStop.fromWire(value['sanctuary'] as String?);
    final enteredAt = DateTime.tryParse('${value['enteredAt']}');
    final lastAt = DateTime.tryParse('${value['lastAt']}');
    final activeMs = value['activeMs'];
    if (sanctuary == null || enteredAt == null || lastAt == null) return null;
    if (activeMs is! int || activeMs < 0) return null;
    return OpenSanctuaryVisit(
      sanctuary: sanctuary,
      enteredAt: enteredAt,
      activeMs: activeMs,
      accruing: value['accruing'] == true,
      lastAt: lastAt,
    );
  }
}

/// One finished visit, ready to store. [activeMs] is already the counted time.
class SanctuaryVisitDraft {
  const SanctuaryVisitDraft({
    required this.sanctuary,
    required this.enteredAt,
    required this.exitedAt,
    required this.activeMs,
  });

  final SanctuaryStop sanctuary;
  final DateTime enteredAt;
  final DateTime exitedAt;
  final int activeMs;

  /// Local calendar day of [enteredAt], `YYYY-MM-DD`.
  String get localDate {
    final local = enteredAt.toLocal();
    final month = local.month.toString().padLeft(2, '0');
    final day = local.day.toString().padLeft(2, '0');
    return '${local.year}-$month-$day';
  }

  Map<String, Object?> toJson() => {
    'sanctuary': sanctuary.wire,
    'enteredAt': enteredAt.toUtc().toIso8601String(),
    'exitedAt': exitedAt.toUtc().toIso8601String(),
    'activeMs': activeMs,
    'localDate': localDate,
  };

  static SanctuaryVisitDraft? fromJson(Object? value) {
    if (value is! Map) return null;
    final sanctuary = SanctuaryStop.fromWire(value['sanctuary'] as String?);
    final enteredAt = DateTime.tryParse('${value['enteredAt']}');
    final exitedAt = DateTime.tryParse('${value['exitedAt']}');
    final activeMs = value['activeMs'];
    if (sanctuary == null || enteredAt == null || exitedAt == null) {
      return null;
    }
    if (activeMs is! int || activeMs <= 0) return null;
    return SanctuaryVisitDraft(
      sanctuary: sanctuary,
      enteredAt: enteredAt,
      exitedAt: exitedAt,
      activeMs: activeMs,
    );
  }
}

/// Closes a visit that was still open when the process died.
///
/// [exitedAt] is the last moment the app actually sampled. Time after that,
/// until the next launch, is not added.
SanctuaryVisitDraft? closeDanglingVisit(OpenSanctuaryVisit visit) {
  if (visit.activeMs <= 0) return null;
  return SanctuaryVisitDraft(
    sanctuary: visit.sanctuary,
    enteredAt: visit.enteredAt,
    exitedAt: visit.lastAt,
    activeMs: visit.activeMs,
  );
}

/// Turns route and playback observations into finished visits.
class SanctuaryClock {
  OpenSanctuaryVisit? open;

  /// Moves the clock to [now] under [observation].
  ///
  /// A visit stays open across pauses. It closes when the route leaves that
  /// stop. Zero and negative durations are not returned.
  List<SanctuaryVisitDraft> apply(
    DateTime now,
    SanctuaryObservation observation,
  ) {
    _elapseUntil(now);
    final closed = <SanctuaryVisitDraft>[];
    final present = observation.route;
    final current = open;
    if (current != null && current.sanctuary != present) {
      final draft = _seal(current);
      if (draft != null) closed.add(draft);
      open = null;
    }
    if (present != null && open == null) {
      open = OpenSanctuaryVisit(
        sanctuary: present,
        enteredAt: now,
        activeMs: 0,
        accruing: observation.accruing,
        lastAt: now,
      );
      return closed;
    }
    final staying = open;
    if (staying != null) {
      open = staying.copy(accruing: observation.accruing, lastAt: now);
    }
    return closed;
  }

  void _elapseUntil(DateTime now) {
    final current = open;
    if (current == null) return;
    if (now.isBefore(current.lastAt)) {
      open = current.copy(lastAt: now, accruing: false);
      return;
    }
    if (!current.accruing) {
      open = current.copy(lastAt: now);
      return;
    }
    final gained = now.difference(current.lastAt).inMilliseconds;
    if (gained <= 0) {
      open = current.copy(lastAt: now);
      return;
    }
    open = current.copy(activeMs: current.activeMs + gained, lastAt: now);
  }

  SanctuaryVisitDraft? _seal(OpenSanctuaryVisit visit) {
    if (visit.activeMs <= 0) return null;
    return SanctuaryVisitDraft(
      sanctuary: visit.sanctuary,
      enteredAt: visit.enteredAt,
      exitedAt: visit.lastAt,
      activeMs: visit.activeMs,
    );
  }
}
