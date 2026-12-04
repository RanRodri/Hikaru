import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:hikaru/features/massage/data/massage_video_source.dart';
import 'package:hikaru/features/merkaba/presentation/merkaba_video.dart';
import 'package:video_player_platform_interface/video_player_platform_interface.dart';

/// Video plugin for widget tests: every video opens at once with [duration]
/// and its position moves with the test clock while it plays.
///
/// Install it with [FakeVideoPlayerPlatform.install] in `setUp`. Real
/// `VideoPlayerController`s then work without a device, network or files.
class FakeVideoPlayerPlatform extends VideoPlayerPlatform {
  FakeVideoPlayerPlatform({this.duration = const Duration(minutes: 5)});

  /// Length every video reports.
  final Duration duration;

  static const Duration _step = Duration(milliseconds: 100);

  final Map<int, _FakePlayer> _players = {};
  int _nextId = 0;

  /// Makes this the video plugin for the current test.
  static FakeVideoPlayerPlatform install({Duration? duration}) {
    final fake = FakeVideoPlayerPlatform(
      duration: duration ?? const Duration(minutes: 5),
    );
    VideoPlayerPlatform.instance = fake;
    return fake;
  }

  @override
  Future<void> init() async {}

  @override
  Future<int?> create(DataSource dataSource) async => _open();

  @override
  Future<int?> createWithOptions(VideoCreationOptions options) async => _open();

  int _open() {
    final id = _nextId++;
    _players[id] = _FakePlayer();
    return id;
  }

  @override
  Stream<VideoEvent> videoEventsFor(int playerId) {
    final player = _players[playerId]!;
    scheduleMicrotask(() {
      player.events.add(
        VideoEvent(
          eventType: VideoEventType.initialized,
          duration: duration,
          size: const Size(1080, 1920),
        ),
      );
    });
    return player.events.stream;
  }

  @override
  Future<void> play(int playerId) async {
    final player = _players[playerId]!;
    player.timer?.cancel();
    player.timer = Timer.periodic(_step, (_) {
      final next = player.position + _step;
      player.position = next > duration ? duration : next;
      if (player.position == duration) {
        player.timer?.cancel();
        player.events.add(VideoEvent(eventType: VideoEventType.completed));
      }
    });
  }

  @override
  Future<void> pause(int playerId) async {
    _players[playerId]?.timer?.cancel();
  }

  @override
  Future<void> seekTo(int playerId, Duration position) async {
    _players[playerId]?.position = position;
  }

  @override
  Future<Duration> getPosition(int playerId) async =>
      _players[playerId]?.position ?? Duration.zero;

  @override
  Future<void> dispose(int playerId) async {
    final player = _players.remove(playerId);
    player?.timer?.cancel();
    await player?.events.close();
  }

  @override
  Future<void> setLooping(int playerId, bool looping) async {}

  @override
  Future<void> setVolume(int playerId, double volume) async {}

  @override
  Future<void> setPlaybackSpeed(int playerId, double speed) async {}

  @override
  Future<void> setMixWithOthers(bool mixWithOthers) async {}

  @override
  Widget buildView(int playerId) => const SizedBox.shrink();

  @override
  Widget buildViewWithOptions(VideoViewOptions options) =>
      const SizedBox.shrink();
}

class _FakePlayer {
  final StreamController<VideoEvent> events = StreamController.broadcast();
  Duration position = Duration.zero;
  Timer? timer;
}

/// Ritual video source that never touches the network or the disk: every
/// video streams from a placeholder address, played by
/// [FakeVideoPlayerPlatform].
class OfflineMassageVideoSource extends MassageVideoSource {
  @override
  Future<MassageVideoLocation> resolve(String storagePath) async =>
      _streamed(storagePath);

  @override
  Future<MassageVideoLocation?> cachedOrSigned(String storagePath) async =>
      _streamed(storagePath);

  @override
  Future<void> prepare(Iterable<String> paths) async {}

  MassageStreamedVideo _streamed(String storagePath) =>
      MassageStreamedVideo(Uri.parse('https://video.test/$storagePath'));
}

/// Merkaba video that never loads, so the screen shows its painted fallback
/// and runs on its own clock.
class FailedMerkabaVideo extends MerkabaVideoPlayback {
  @override
  MerkabaVideoStatus get status => MerkabaVideoStatus.failed;
  @override
  void load() {}
  @override
  Future<void> play(Duration clock) async {}
  @override
  Future<void> pause() async {}
  @override
  Future<void> seek(Duration clock) async {}
  @override
  Future<void> sync(Duration clock) async {}
  @override
  Future<void> keepForNextTime() async {}
  @override
  Widget buildView() => const SizedBox.shrink();
}

/// Provider overrides that keep every video offline in widget tests. Pair
/// them with [FakeVideoPlayerPlatform.install].
final List<Override> offlineVideoOverrides = [
  merkabaVideoPlaybackFactoryProvider.overrideWithValue(
    (_) => FailedMerkabaVideo(),
  ),
  massageVideoSourceProvider.overrideWithValue(OfflineMassageVideoSource()),
];
