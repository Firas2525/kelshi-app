import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

class ObjDWidgetVideo extends StatefulWidget {
  const ObjDWidgetVideo({
    super.key,
    required this.url,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    this.backgroundColor = Colors.black,
    this.pauseOnEnterFullscreen = false, // set true if you want pause on enter
  });

  final String url;
  final EdgeInsets padding;
  final Color backgroundColor;
  final bool pauseOnEnterFullscreen;

  @override
  State<ObjDWidgetVideo> createState() => _ObjDWidgetVideoState();
}

class _ObjDWidgetVideoState extends State<ObjDWidgetVideo> {
  late final VideoPlayerController _controller;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.url))
      ..setLooping(true)
      ..initialize().then((_) {
        if (mounted) setState(() => _ready = true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (!_ready) return;
    setState(() {
      _controller.value.isPlaying ? _controller.pause() : _controller.play();
    });
  }

  Future<void> _openFullscreen() async {
    if (!_ready) return;

    final wasPlaying = _controller.value.isPlaying;
    final currentPos = _controller.value.position;

    // Optional behavior: always pause on entering fullscreen
    final startPlaying = widget.pauseOnEnterFullscreen ? false : wasPlaying;

    _controller.pause();
    final result = await Navigator.of(context).push<Map<String, dynamic>>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => _FullscreenVideoPage(
          url: widget.url,
          startPosition: currentPos,
          startPlaying: startPlaying,
          backgroundColor: widget.backgroundColor,
        ),
      ),
    );

    if (!mounted) return;
    if (result != null) {
      final Duration? pos = result['position'] as Duration?;
      final bool? shouldPlay = result['play'] as bool?;
      if (pos != null) {
        await _controller.seekTo(pos);
      }
      if (shouldPlay == true) {
        _controller.play();
      } else {
        _controller.pause();
      }
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      width: double.infinity,
      child: Padding(
        padding: widget.padding,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Video area with preserved aspect ratio inside fixed box
              Container(
                color: widget.backgroundColor,
                child: Center(
                  child: _ready
                      ? FittedBox(
                          fit: BoxFit.contain,
                          child: SizedBox(
                            width: _controller.value.size.width,
                            height: _controller.value.size.height,
                            child: VideoPlayer(_controller),
                          ),
                        )
                      : const SizedBox(
                          width: 28,
                          height: 28,
                          child: CircularProgressIndicator(strokeWidth: 2.8),
                        ),
                ),
              ),

              // Play/Pause (bottom-right)
              Positioned(
                right: 8,
                bottom: 8,
                child: Material(
                  color: Colors.black54,
                  shape: const CircleBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: IconButton(
                    onPressed: _toggle,
                    icon: Icon(
                      _ready && _controller.value.isPlaying
                          ? Icons.pause
                          : Icons.play_arrow,
                    ),
                    color: Colors.white,
                    tooltip: 'Play/Pause',
                  ),
                ),
              ),

              // Fullscreen (top-right)
              Align(
                alignment: Alignment.bottomLeft,
                child: Material(
                  color: Colors.black54,
                  shape: const CircleBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: IconButton(
                    onPressed: _openFullscreen,
                    icon: const Icon(Icons.fullscreen),
                    color: Colors.white,
                    tooltip: 'Fullscreen',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FullscreenVideoPage extends StatefulWidget {
  const _FullscreenVideoPage({
    required this.url,
    required this.startPosition,
    required this.startPlaying,
    required this.backgroundColor,
  });

  final String url;
  final Duration startPosition;
  final bool startPlaying;
  final Color backgroundColor;

  @override
  State<_FullscreenVideoPage> createState() => _FullscreenVideoPageState();
}

class _FullscreenVideoPageState extends State<_FullscreenVideoPage> {
  late final VideoPlayerController _controller;
  bool _ready = false;

  // Scrubbing state (precise slider)
  bool _isScrubbing = false;
  bool _wasPlayingBeforeScrub = false;
  double? _scrubMs;
  final GlobalKey _sliderKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    // Immersive landscape
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations(
      [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight],
    );

    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.url))
      ..setLooping(true)
      ..initialize().then((_) async {
        await _controller.seekTo(widget.startPosition);
        if (widget.startPlaying) _controller.play();
        if (mounted) setState(() => _ready = true);
      });

    // Rebuild as position/buffer changes
    _controller.addListener(() {
      if (mounted && !_isScrubbing) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    // Restore UI & orientation
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    super.dispose();
  }

  void _toggle() {
    if (!_ready) return;
    setState(() {
      _controller.value.isPlaying ? _controller.pause() : _controller.play();
    });
  }

  void _close() {
    Navigator.of(context).pop({
      'position': _controller.value.position,
      'play': _controller.value.isPlaying,
    });
  }

  String _fmt(Duration d) {
    final totalSeconds = d.inSeconds;
    final h = totalSeconds ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    final s = totalSeconds % 60;
    final mm = h > 0 ? m.toString().padLeft(2, '0') : '$m';
    final ss = s.toString().padLeft(2, '0');
    return h > 0 ? '$h:$mm:$ss' : '$mm:$ss';
  }

  Duration _clampToDuration(Duration d) {
    final total = _controller.value.duration.inMilliseconds;
    final ms = d.inMilliseconds.clamp(0, total > 16 ? total - 16 : total);
    return Duration(milliseconds: ms);
  }

  @override
  Widget build(BuildContext context) {
    final value = _controller.value;
    final duration = value.duration;
    final position = value.position;

    return Scaffold(
      backgroundColor: widget.backgroundColor,
      body: Stack(
        children: [
          // Video centered, correct ratio
          Center(
            child: _ready
                ? AspectRatio(
                    aspectRatio: value.aspectRatio,
                    child: VideoPlayer(_controller),
                  )
                : const SizedBox(
                    width: 36,
                    height: 36,
                    child: CircularProgressIndicator(strokeWidth: 3),
                  ),
          ),

          // Close button
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Material(
                  color: Colors.black54,
                  shape: const CircleBorder(),
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: _close,
                    tooltip: 'Close',
                  ),
                ),
              ),
            ),
          ),

          // Bottom controls with precise slider + time + speed
          if (_ready)
            SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.35),
                        Colors.black.withValues(alpha: 0.6),
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Slider: tap & drag (no overshoot)
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTapDown: (details) async {
                          final box = _sliderKey.currentContext
                              ?.findRenderObject() as RenderBox?;
                          if (box == null) return;
                          final dx = details.localPosition.dx
                              .clamp(0.0, box.size.width);
                          final durationMs = duration.inMilliseconds.toDouble();
                          final newMs = (dx / box.size.width) * durationMs;
                          final target = _clampToDuration(
                              Duration(milliseconds: newMs.round()));
                          final playing = _controller.value.isPlaying;
                          await _controller.pause();
                          await _controller.seekTo(target);
                          if (playing) _controller.play();
                          setState(() => _scrubMs = null);
                        },
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: 3,
                            thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 7),
                            overlayShape: const RoundSliderOverlayShape(
                                overlayRadius: 14),
                            activeTrackColor: Colors.redAccent,
                            inactiveTrackColor: Colors.white24,
                            thumbColor: Colors.white,
                            overlayColor: Colors.white24,
                          ),
                          child: Slider(
                            key: _sliderKey,
                            min: 0,
                            max: duration.inMilliseconds
                                .toDouble()
                                .clamp(1.0, double.infinity),
                            value: (() {
                              if (_isScrubbing && _scrubMs != null)
                                return _scrubMs!;
                              return position.inMilliseconds.toDouble().clamp(
                                  0.0, duration.inMilliseconds.toDouble());
                            })(),
                            onChangeStart: (v) {
                              _isScrubbing = true;
                              _wasPlayingBeforeScrub =
                                  _controller.value.isPlaying;
                              _controller.pause();
                              _scrubMs = v;
                              setState(() {});
                            },
                            onChanged: (v) {
                              _scrubMs = v;
                              setState(() {});
                            },
                            onChangeEnd: (v) async {
                              final target = _clampToDuration(
                                  Duration(milliseconds: v.round()));
                              await _controller.seekTo(target);
                              if (_wasPlayingBeforeScrub) {
                                await _controller.play();
                              }
                              _isScrubbing = false;
                              _scrubMs = null;
                              setState(() {});
                            },
                          ),
                        ),
                      ),

                      // Time + play/pause + speed
                      Row(
                        children: [
                          IconButton(
                            onPressed: _toggle,
                            icon: Icon(
                              value.isPlaying ? Icons.pause : Icons.play_arrow,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _fmt(position),
                            style: const TextStyle(color: Colors.white),
                          ),
                          const Text(' / ',
                              style: TextStyle(color: Colors.white70)),
                          Text(
                            _fmt(duration),
                            style: const TextStyle(color: Colors.white70),
                          ),
                          const Spacer(),
                          PopupMenuButton<double>(
                            tooltip: 'Speed',
                            icon: const Icon(Icons.speed, color: Colors.white),
                            onSelected: (v) async {
                              await _controller.setPlaybackSpeed(v);
                              setState(() {});
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(value: 0.5, child: Text('0.5x')),
                              PopupMenuItem(value: 0.75, child: Text('0.75x')),
                              PopupMenuItem(value: 1.0, child: Text('1.0x')),
                              PopupMenuItem(value: 1.25, child: Text('1.25x')),
                              PopupMenuItem(value: 1.5, child: Text('1.5x')),
                              PopupMenuItem(value: 2.0, child: Text('2.0x')),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
