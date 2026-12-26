import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';
import 'video_catalog.dart';

/// Abstract playback handle so [HpVideoPlayer] uses Flutter's official
/// [VideoPlayerController] in production while remaining 100% unit-testable
/// (play/pause, loading, seek, volume, fullscreen, error, retry, disposal).
abstract class HpVideoPlaybackController extends ChangeNotifier {
  bool get isInitialized;
  bool get isPlaying;
  bool get isBuffering;
  bool get hasError;
  String? get errorDescription;
  Duration get position;
  Duration get duration;
  double get volume;
  double get aspectRatio;

  Future<void> initialize();
  Future<void> play();
  Future<void> pause();
  Future<void> seekTo(Duration position);
  Future<void> setVolume(double volume);

  /// Builds the actual video surface widget when initialized.
  Widget buildVideoSurface();
}

/// Default production controller backed by Flutter's `video_player` package.
class NetworkVideoPlaybackController extends HpVideoPlaybackController {
  NetworkVideoPlaybackController(String videoUrl)
      : _controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl)) {
    _controller.addListener(_handleTick);
  }

  final VideoPlayerController _controller;

  void _handleTick() {
    notifyListeners();
  }

  @override
  bool get isInitialized => _controller.value.isInitialized;

  @override
  bool get isPlaying => _controller.value.isPlaying;

  @override
  bool get isBuffering => _controller.value.isBuffering;

  @override
  bool get hasError => _controller.value.hasError;

  @override
  String? get errorDescription => _controller.value.errorDescription;

  @override
  Duration get position => _controller.value.position;

  @override
  Duration get duration => _controller.value.duration;

  @override
  double get volume => _controller.value.volume;

  @override
  double get aspectRatio {
    final ratio = _controller.value.aspectRatio;
    if (!ratio.isFinite || ratio <= 0) return 16 / 9;
    return ratio;
  }

  @override
  Future<void> initialize() async {
    await _controller.initialize();
    await _controller.setLooping(false);
    notifyListeners();
  }

  @override
  Future<void> play() async {
    await _controller.play();
    notifyListeners();
  }

  @override
  Future<void> pause() async {
    await _controller.pause();
    notifyListeners();
  }

  @override
  Future<void> seekTo(Duration position) async {
    await _controller.seekTo(position);
    notifyListeners();
  }

  @override
  Future<void> setVolume(double volume) async {
    await _controller.setVolume(volume.clamp(0.0, 1.0));
    notifyListeners();
  }

  @override
  Widget buildVideoSurface() => VideoPlayer(_controller);

  @override
  void dispose() {
    _controller.removeListener(_handleTick);
    _controller.dispose();
    super.dispose();
  }
}

typedef HpVideoControllerFactory = HpVideoPlaybackController Function(
  String videoUrl,
);

/// Reusable HerPresence video player built on Flutter's `video_player` package.
///
/// Supports:
/// - Play & Pause
/// - Loading / Buffering indicator
/// - Interactive progress bar & seeking
/// - Volume & mute controls
/// - Full-screen landscape playback
/// - Network / playback error handling with Retry
/// - Proper controller lifecycle & disposal
class HpVideoPlayer extends StatefulWidget {
  const HpVideoPlayer({
    super.key,
    required this.media,
    this.controllerFactory,
    this.autoInitialize = false,
  });

  final VideoMediaItem media;
  final HpVideoControllerFactory? controllerFactory;
  final bool autoInitialize;

  /// Optional test hook allowing widget tests to override the default network
  /// controller factory across the app without modifying individual screens.
  static HpVideoControllerFactory? debugControllerFactoryOverride;

  @override
  State<HpVideoPlayer> createState() => _HpVideoPlayerState();
}

class _HpVideoPlayerState extends State<HpVideoPlayer> {
  HpVideoPlaybackController? _controller;
  bool _isInitializing = false;
  String? _errorMessage;
  bool _showVolumeSlider = false;
  double _lastNonZeroVolume = 1.0;
  double? _scrubValueMs;
  bool _isOpeningFullscreen = false;

  @override
  void initState() {
    super.initState();
    if (widget.autoInitialize) {
      _initializeAndOptionallyPlay(autoPlay: false);
    }
  }

  @override
  void didUpdateWidget(covariant HpVideoPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.media.videoUrl != widget.media.videoUrl) {
      _disposeController();
      if (widget.autoInitialize) {
        _initializeAndOptionallyPlay(autoPlay: false);
      }
    }
  }

  HpVideoPlaybackController _createController(String url) {
    final factory = widget.controllerFactory ??
        HpVideoPlayer.debugControllerFactoryOverride;
    if (factory != null) {
      return factory(url);
    }
    return NetworkVideoPlaybackController(url);
  }

  void _disposeController() {
    _controller?.removeListener(_onControllerUpdated);
    _controller?.dispose();
    _controller = null;
    _scrubValueMs = null;
  }

  void _onControllerUpdated() {
    if (!mounted) return;
    final ctrl = _controller;
    if (ctrl != null && ctrl.hasError && _errorMessage == null) {
      _errorMessage = _friendlyError(ctrl.errorDescription);
    }
    setState(() {});
  }

  String _friendlyError(Object? raw) {
    final details = raw?.toString() ?? '';
    if (details.toLowerCase().contains('socket') ||
        details.toLowerCase().contains('network') ||
        details.toLowerCase().contains('host')) {
      return 'Unable to reach the video stream. Check your internet connection and tap Retry.';
    }
    return 'Video playback could not start. Please check your connection and tap Retry.';
  }

  Future<void> _initializeAndOptionallyPlay({required bool autoPlay}) async {
    final uri = Uri.tryParse(widget.media.videoUrl);
    if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
      setState(() {
        _errorMessage = 'This lesson does not have a valid video stream URL yet.';
      });
      return;
    }

    _disposeController();
    setState(() {
      _isInitializing = true;
      _errorMessage = null;
    });

    final controller = _createController(widget.media.videoUrl);
    controller.addListener(_onControllerUpdated);
    _controller = controller;

    try {
      await controller.initialize();
      if (!mounted || _controller != controller) return;

      if (controller.hasError) {
        setState(() {
          _isInitializing = false;
          _errorMessage = _friendlyError(controller.errorDescription);
        });
        return;
      }

      setState(() => _isInitializing = false);
      if (autoPlay) {
        await controller.play();
      }
    } catch (error) {
      if (!mounted || _controller != controller) return;
      setState(() {
        _isInitializing = false;
        _errorMessage = _friendlyError(error);
      });
    }
  }

  Future<void> _togglePlayPause() async {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.isInitialized) {
      await _initializeAndOptionallyPlay(autoPlay: true);
      return;
    }
    if (ctrl.isPlaying) {
      await ctrl.pause();
    } else {
      if (ctrl.duration > Duration.zero && ctrl.position >= ctrl.duration) {
        await ctrl.seekTo(Duration.zero);
      }
      await ctrl.play();
    }
  }

  Future<void> _toggleMute() async {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.isInitialized) return;
    if (ctrl.volume > 0) {
      _lastNonZeroVolume = ctrl.volume;
      await ctrl.setVolume(0);
    } else {
      await ctrl.setVolume(_lastNonZeroVolume > 0 ? _lastNonZeroVolume : 1.0);
    }
  }

  Future<void> _openFullscreen() async {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.isInitialized || _isOpeningFullscreen) return;
    _isOpeningFullscreen = true;
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute(
          fullscreenDialog: true,
          builder: (_) => _HpFullscreenVideoPage(
            title: widget.media.title,
            controller: ctrl,
          ),
        ),
      );
    } finally {
      _isOpeningFullscreen = false;
      if (mounted) setState(() {});
    }
  }

  String _formatDuration(Duration d) {
    final totalSeconds = d.inSeconds.clamp(0, 86400);
    final minutes = (totalSeconds ~/ 60).toString();
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _disposeController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final ctrl = _controller;
    final isReady = ctrl != null && ctrl.isInitialized && _errorMessage == null;
    final durationMs =
        isReady ? ctrl.duration.inMilliseconds.clamp(1, 36000000) : 1;
    final currentMs = isReady
        ? (_scrubValueMs ?? ctrl.position.inMilliseconds.toDouble())
            .clamp(0.0, durationMs.toDouble())
        : 0.0;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: AppRadii.card,
        border: Border.all(color: colorScheme.outlineVariant, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Video / Poster Viewport
          AspectRatio(
            aspectRatio: isReady ? ctrl.aspectRatio.clamp(1.2, 2.2) : 16 / 9,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (isReady)
                  Container(
                    color: Colors.black,
                    alignment: Alignment.center,
                    child: AspectRatio(
                      aspectRatio: ctrl.aspectRatio,
                      child: ctrl.buildVideoSurface(),
                    ),
                  )
                else
                  Image.asset(
                    widget.media.posterAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: colorScheme.surfaceContainer,
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.ondemand_video_outlined,
                        size: 36,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),

                // Subtle scrim when paused, uninitialized, or error
                if (!isReady || !ctrl.isPlaying)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.16),
                          Colors.black.withValues(alpha: 0.42),
                        ],
                      ),
                    ),
                  ),

                // Center Play/Pause, Loading Spinner, or Error Overlay
                if (_errorMessage != null)
                  _VideoErrorOverlay(
                    message: _errorMessage!,
                    onRetry: () => _initializeAndOptionallyPlay(autoPlay: true),
                  )
                else if (_isInitializing || (isReady && ctrl.isBuffering))
                  const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.mutedGold,
                      strokeWidth: 2.6,
                    ),
                  )
                else
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _togglePlayPause,
                    child: Center(
                      child: AnimatedOpacity(
                        opacity: (isReady && ctrl.isPlaying) ? 0.0 : 1.0,
                        duration: const Duration(milliseconds: 200),
                        child: Container(
                          width: 58,
                          height: 58,
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerLowest
                                .withValues(alpha: 0.94),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.mutedGold,
                              width: 1.4,
                            ),
                          ),
                          child: Icon(
                            (isReady && ctrl.isPlaying)
                                ? Icons.pause
                                : Icons.play_arrow_rounded,
                            size: 32,
                            color: colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ),

                // Top-right badge when uninitialized
                if (!isReady && !_isInitializing && _errorMessage == null)
                  Positioned(
                    bottom: AppSpacing.sm,
                    right: AppSpacing.sm,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.inverseSurface,
                        borderRadius: AppRadii.pill,
                      ),
                      child: Text(
                        'VIDEO · ${widget.media.durationLabel}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.onInverseSurface,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Playback Control Bar
          Container(
            color: colorScheme.surfaceContainerLowest,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.sm,
              AppSpacing.xs,
              AppSpacing.sm,
              AppSpacing.xs,
            ),
            child: Column(
              children: [
                // Interactive Progress / Seek Bar
                Row(
                  children: [
                    IconButton(
                      tooltip: (isReady && ctrl.isPlaying) ? 'Pause' : 'Play',
                      icon: Icon(
                        (isReady && ctrl.isPlaying)
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        color: colorScheme.primary,
                      ),
                      onPressed: _isInitializing ? null : _togglePlayPause,
                    ),
                    Text(
                      isReady
                          ? _formatDuration(
                              Duration(milliseconds: currentMs.round()),
                            )
                          : '0:00',
                      style: theme.textTheme.labelSmall,
                    ),
                    Expanded(
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 3,
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 6,
                          ),
                          overlayShape: const RoundSliderOverlayShape(
                            overlayRadius: 12,
                          ),
                          activeTrackColor: colorScheme.primary,
                          inactiveTrackColor: colorScheme.outlineVariant,
                          thumbColor: AppColors.mutedGold,
                        ),
                        child: Slider(
                          value: currentMs,
                          min: 0,
                          max: durationMs.toDouble(),
                          onChanged: isReady
                              ? (val) => setState(() => _scrubValueMs = val)
                              : null,
                          onChangeEnd: isReady
                              ? (val) async {
                                  await ctrl.seekTo(
                                    Duration(milliseconds: val.round()),
                                  );
                                  if (mounted) {
                                    setState(() => _scrubValueMs = null);
                                  }
                                }
                              : null,
                        ),
                      ),
                    ),
                    Text(
                      isReady
                          ? _formatDuration(ctrl.duration)
                          : widget.media.durationLabel,
                      style: theme.textTheme.labelSmall,
                    ),
                    IconButton(
                      tooltip: (isReady && ctrl.volume == 0)
                          ? 'Unmute'
                          : 'Volume & Mute',
                      icon: Icon(
                        (isReady && ctrl.volume == 0)
                            ? Icons.volume_off_outlined
                            : Icons.volume_up_outlined,
                        size: 20,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      onPressed: isReady
                          ? () {
                              setState(
                                () => _showVolumeSlider = !_showVolumeSlider,
                              );
                            }
                          : null,
                    ),
                    IconButton(
                      tooltip: 'Full screen',
                      icon: Icon(
                        Icons.fullscreen_rounded,
                        size: 22,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      onPressed: isReady ? _openFullscreen : null,
                    ),
                  ],
                ),

                // Expandable Volume Control Row
                if (_showVolumeSlider && isReady)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      0,
                      AppSpacing.md,
                      AppSpacing.xs,
                    ),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: _toggleMute,
                          child: Text(
                            ctrl.volume == 0 ? 'Unmute' : 'Mute',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Slider(
                            value: ctrl.volume.clamp(0.0, 1.0),
                            min: 0,
                            max: 1,
                            activeColor: colorScheme.secondary,
                            onChanged: (v) => ctrl.setVolume(v),
                          ),
                        ),
                        Text(
                          '${(ctrl.volume * 100).round()}%',
                          style: theme.textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),

                // Subtle honest sample stream caption
                if (widget.media.sourceAttribution.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      0,
                      AppSpacing.md,
                      AppSpacing.xs,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.ondemand_video_outlined,
                          size: 13,
                          color: colorScheme.secondary,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Expanded(
                          child: Text(
                            widget.media.sourceAttribution,
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontSize: 10,
                              color: colorScheme.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VideoErrorOverlay extends StatelessWidget {
  const _VideoErrorOverlay({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      color: Colors.black.withValues(alpha: 0.72),
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.wifi_off_rounded,
                color: AppColors.mutedGold,
                size: 28,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.sm),
              OutlinedButton.icon(
                onPressed: onRetry,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: AppColors.mutedGold),
                ),
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HpFullscreenVideoPage extends StatefulWidget {
  const _HpFullscreenVideoPage({
    required this.title,
    required this.controller,
  });

  final String title;
  final HpVideoPlaybackController controller;

  @override
  State<_HpFullscreenVideoPage> createState() => _HpFullscreenVideoPageState();
}

class _HpFullscreenVideoPageState extends State<_HpFullscreenVideoPage> {
  double? _scrubValueMs;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_handleTick);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations(const [
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
      DeviceOrientation.portraitUp,
    ]);
  }

  void _handleTick() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleTick);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations(const [
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  String _formatDuration(Duration d) {
    final totalSeconds = d.inSeconds.clamp(0, 86400);
    final minutes = (totalSeconds ~/ 60).toString();
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = widget.controller;
    final durationMs = ctrl.duration.inMilliseconds.clamp(1, 36000000);
    final currentMs = (_scrubValueMs ?? ctrl.position.inMilliseconds.toDouble())
        .clamp(0.0, durationMs.toDouble());

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: AspectRatio(
                aspectRatio: ctrl.aspectRatio,
                child: ctrl.buildVideoSurface(),
              ),
            ),
            Positioned(
              top: AppSpacing.md,
              left: AppSpacing.md,
              right: AppSpacing.md,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Exit full screen',
                    icon: const Icon(
                      Icons.fullscreen_exit_rounded,
                      color: Colors.white,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            Positioned(
              left: AppSpacing.md,
              right: AppSpacing.md,
              bottom: AppSpacing.md,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.65),
                  borderRadius: AppRadii.card,
                ),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: ctrl.isPlaying ? 'Pause' : 'Play',
                      icon: Icon(
                        ctrl.isPlaying
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        color: Colors.white,
                      ),
                      onPressed: () =>
                          ctrl.isPlaying ? ctrl.pause() : ctrl.play(),
                    ),
                    Text(
                      _formatDuration(
                        Duration(milliseconds: currentMs.round()),
                      ),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    Expanded(
                      child: Slider(
                        value: currentMs,
                        min: 0,
                        max: durationMs.toDouble(),
                        activeColor: AppColors.mutedGold,
                        inactiveColor: Colors.white38,
                        onChanged: (val) =>
                            setState(() => _scrubValueMs = val),
                        onChangeEnd: (val) async {
                          await ctrl.seekTo(
                            Duration(milliseconds: val.round()),
                          );
                          if (mounted) setState(() => _scrubValueMs = null);
                        },
                      ),
                    ),
                    Text(
                      _formatDuration(ctrl.duration),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    IconButton(
                      tooltip: ctrl.volume == 0 ? 'Unmute' : 'Mute',
                      icon: Icon(
                        ctrl.volume == 0
                            ? Icons.volume_off_outlined
                            : Icons.volume_up_outlined,
                        color: Colors.white,
                      ),
                      onPressed: () =>
                          ctrl.setVolume(ctrl.volume == 0 ? 1.0 : 0.0),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
