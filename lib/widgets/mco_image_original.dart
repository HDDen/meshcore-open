import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../helpers/mcoimg_codec.dart';
import '../services/app_settings_service.dart';
import '../services/mco_image_pack_originals.dart';
import 'mco_image_message.dart';

typedef _McoImageDisplay = ({ResolvedMcoImageOriginal? original, double? maxChatSize});

/// Renders a received MCOimg message, preferring the original image
/// (Lottie/webp/png/gif/jpg) from an installed *.mcoimg.pack when the
/// payload identity hash matches a pack item. Falls back to rendering the
/// received LoRa version when the image is unknown or the original file is
/// missing. Found originals use their natural dimensions multiplied by the
/// replacement scale; Lottie also applies its dedicated size percentage. If
/// no original exists, the MCOimg render is used. Optional pack maxChatSize
/// caps either representation in chats while preserving its aspect ratio.
class MCOImageOriginalOrFallback extends StatefulWidget {
  final String text;
  final MCOImage image;
  final double maxSize;

  /// When true, always render the received LoRa version even if a pack
  /// original exists (per-message user override).
  final bool forceLora;
  final bool expandOriginalToMaxSize;

  /// Gallery previews use their own tile limits, not the pack chat limit.
  final bool applyChatSize;
  final List<String> originalRelativePaths;

  const MCOImageOriginalOrFallback({
    super.key,
    required this.text,
    required this.image,
    this.maxSize = 200,
    this.forceLora = false,
    this.expandOriginalToMaxSize = false,
    this.applyChatSize = true,
    this.originalRelativePaths = const [],
  });

  @override
  State<MCOImageOriginalOrFallback> createState() =>
      _MCOImageOriginalOrFallbackState();
}

class _MCOImageOriginalOrFallbackState
    extends State<MCOImageOriginalOrFallback> {
  late Future<_McoImageDisplay>
      _originalFuture;
  final Set<String> _rejectedOriginalPaths = {};

  // Memoized sharpened still, keyed by "<text>|<sharpness>". Sharpening runs a
  // CPU unsharp mask over the decoded pixels, so it uses a single (first)
  // frame — animated GIFs won't animate while sharpness > 0.
  Future<ui.Image?>? _sharpenFuture;
  String? _sharpenKey;

  @override
  void initState() {
    super.initState();
    _originalFuture = _resolve();
  }

  @override
  void didUpdateWidget(covariant MCOImageOriginalOrFallback oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text ||
        oldWidget.forceLora != widget.forceLora ||
        oldWidget.applyChatSize != widget.applyChatSize ||
        oldWidget.originalRelativePaths != widget.originalRelativePaths) {
      _rejectedOriginalPaths.clear();
      _originalFuture = _resolve();
      _sharpenKey = null;
      _sharpenFuture = null;
    }
  }

  Future<_McoImageDisplay> _resolve() async {
    final maxChatSize = widget.applyChatSize
        ? await McoImagePackOriginals.instance.maxChatSizeForText(widget.text)
        : null;
    if (widget.forceLora) {
      return (original: null, maxChatSize: maxChatSize);
    }
    final original = widget.originalRelativePaths.isNotEmpty
        ? await McoImagePackOriginals.instance.resolveOriginalCandidates(
            widget.originalRelativePaths,
            excludedRelativePaths: _rejectedOriginalPaths,
          )
        : await McoImagePackOriginals.instance.resolveOriginalForText(
            widget.text,
            excludedRelativePaths: _rejectedOriginalPaths,
          );
    return (original: original, maxChatSize: maxChatSize);
  }

  void _rejectOriginal(ResolvedMcoImageOriginal original) {
    if (!_rejectedOriginalPaths.add(original.relativePath)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        _originalFuture = _resolve();
        _sharpenKey = null;
        _sharpenFuture = null;
      });
    });
  }

  /// Builds a sharpened still image using an unsharp-mask 3x3 convolution.
  /// [sharpness] is 0–10; higher values enhance edges more strongly.
  Future<ui.Image?> _buildSharpened(File file, int sharpness) async {
    try {
      final bytes = await file.readAsBytes();
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      final image = frame.image;
      final w = image.width;
      final h = image.height;
      final byteData = await image.toByteData(
        format: ui.ImageByteFormat.rawRgba,
      );
      image.dispose();
      if (byteData == null || w <= 0 || h <= 0) return null;

      final src = byteData.buffer.asUint8List();
      final out = _applyUnsharpMask(src, w, h, sharpness);

      final completer = Completer<ui.Image>();
      ui.decodeImageFromPixels(
        out,
        w,
        h,
        ui.PixelFormat.rgba8888,
        completer.complete,
      );
      return await completer.future;
    } catch (_) {
      return null;
    }
  }

  Uint8List _applyUnsharpMask(Uint8List src, int w, int h, int sharpness) {
    final out = Uint8List.fromList(src);
    // Map 1..10 to a per-neighbor kernel weight (0.1..1.0). Center weight is
    // 1 + 4k so the kernel keeps overall brightness roughly constant.
    final k = sharpness * 0.1;
    final center = 1.0 + 4.0 * k;
    for (int y = 0; y < h; y++) {
      final yUp = y > 0 ? y - 1 : y;
      final yDown = y < h - 1 ? y + 1 : y;
      for (int x = 0; x < w; x++) {
        final xLeft = x > 0 ? x - 1 : x;
        final xRight = x < w - 1 ? x + 1 : x;
        final i = (y * w + x) * 4;
        final up = (yUp * w + x) * 4;
        final down = (yDown * w + x) * 4;
        final left = (y * w + xLeft) * 4;
        final right = (y * w + xRight) * 4;
        for (int c = 0; c < 3; c++) {
          final value =
              center * src[i + c] -
              k *
                  (src[up + c] +
                      src[down + c] +
                      src[left + c] +
                      src[right + c]);
          out[i + c] = value < 0
              ? 0
              : value > 255
              ? 255
              : value.round();
        }
        // Alpha untouched.
        out[i + 3] = src[i + 3];
      }
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppSettingsService>().settings;
    final imageScale = settings.mcoImageReplacementsScale
        .clamp(1.0, 5.0)
        .toDouble();
    final lottieScalePercent = settings.mcoImageReplacementsLottieScalePercent
        .clamp(10, 100)
        .toInt();
    return FutureBuilder<_McoImageDisplay>(
      future: _originalFuture,
      builder: (context, snapshot) {
        final display = snapshot.data;
        if (display == null) {
          return const SizedBox.shrink();
        }
        final resolved = display.original;
        final chatMaxSize = display.maxChatSize;
        final maxSize = chatMaxSize != null && chatMaxSize < widget.maxSize
            ? chatMaxSize
            : widget.maxSize;
        final longestSide = widget.image.width > widget.image.height
            ? widget.image.width
            : widget.image.height;
        final displayScale = widget.forceLora || widget.expandOriginalToMaxSize
            ? maxSize / longestSide
            : (imageScale > maxSize / longestSide
                  ? maxSize / longestSide
                  : imageScale);
        final displayWidth = widget.image.width * displayScale;
        final displayHeight = widget.image.height * displayScale;

        Widget fallbackLora() {
          return MCOImageMessage(image: widget.image, maxSize: maxSize);
        }

        Widget replacementSizedFallback() {
          return SizedBox(
            width: displayWidth,
            height: displayHeight,
            child: MCOImageMessage(
              image: widget.image,
              maxSize: longestSide * displayScale,
            ),
          );
        }

        if (resolved == null) {
          return snapshot.connectionState == ConnectionState.done
              ? fallbackLora()
              : replacementSizedFallback();
        }

        final resolvedDisplaySize = resolved.isLottie
            ? resolved.displaySizeAtScale(
                imageScale * lottieScalePercent / 100,
                maxSize: widget.expandOriginalToMaxSize ? maxSize : chatMaxSize,
              )
            : (widget.expandOriginalToMaxSize
                  ? resolved.displaySizeAtScale(
                      maxSize / resolved.naturalSize.longestSide,
                    )
                  : resolved.displaySizeAtScale(imageScale, maxSize: chatMaxSize));

        // Nearest-neighbor preserves hard pixel edges when scaling originals.
        final filterQuality = settings.mcoImageScaleNearestNeighbor
            ? FilterQuality.none
            : FilterQuality.medium;
        final sharpness = settings.mcoImageReplacementsSharpness.clamp(0, 10);
        final canSharpen = !resolved.isAnimatedRaster;

        Widget fallbackImage() => _ViewportAwareRaster(
          file: resolved.file,
          fit: BoxFit.contain,
          filterQuality: filterQuality,
          onError: () => _rejectOriginal(resolved),
          fallback: replacementSizedFallback(),
        );

        Widget imageWidget;
        if (resolved.isLottie) {
          final composition = resolved.lottieComposition;
          if (composition == null) {
            _rejectOriginal(resolved);
            imageWidget = replacementSizedFallback();
          } else {
            imageWidget = _ViewportAwareLottie(composition: composition);
          }
        } else if (sharpness > 0 && canSharpen) {
          final key = '${resolved.relativePath}|$sharpness';
          if (_sharpenKey != key) {
            _sharpenKey = key;
            _sharpenFuture = _buildSharpened(resolved.file, sharpness);
          }
          imageWidget = FutureBuilder<ui.Image?>(
            future: _sharpenFuture,
            builder: (context, sharpSnap) {
              final sharpened = sharpSnap.data;
              if (sharpened == null) return fallbackImage();
              return RawImage(
                image: sharpened,
                fit: BoxFit.contain,
                filterQuality: filterQuality,
              );
            },
          );
        } else {
          _sharpenKey = null;
          _sharpenFuture = null;
          imageWidget = fallbackImage();
        }

        return SizedBox(
          width: resolvedDisplaySize.width,
          height: resolvedDisplaySize.height,
          child: imageWidget,
        );
      },
    );
  }
}

class _ViewportAwareRaster extends StatefulWidget {
  final File file;
  final BoxFit fit;
  final FilterQuality filterQuality;
  final VoidCallback onError;
  final Widget fallback;

  const _ViewportAwareRaster({
    required this.file,
    required this.fit,
    required this.filterQuality,
    required this.onError,
    required this.fallback,
  });

  @override
  State<_ViewportAwareRaster> createState() => _ViewportAwareRasterState();
}

class _ViewportAwareRasterState extends State<_ViewportAwareRaster>
    with WidgetsBindingObserver {
  final Key _visibilityKey = UniqueKey();
  bool _visible = true;
  bool _tickerEnabled = true;
  bool _appResumed = true;
  ImageStream? _stream;
  ImageStreamListener? _listener;
  ui.Image? _image;
  Object? _error;

  bool get _shouldListen => _visible && _tickerEnabled && _appResumed;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _appResumed =
        WidgetsBinding.instance.lifecycleState == null ||
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _tickerEnabled = TickerMode.valuesOf(context).enabled;
    _syncStream();
  }

  @override
  void didUpdateWidget(covariant _ViewportAwareRaster oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.file.path != widget.file.path) {
      _stopListening();
      _image = null;
      _error = null;
    }
    _syncStream();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _appResumed = state == AppLifecycleState.resumed;
    _syncStream();
  }

  void _syncStream() {
    if (!mounted) return;
    if (!_shouldListen) {
      _stopListening();
      return;
    }

    final provider = FileImage(widget.file);
    final stream = provider.resolve(createLocalImageConfiguration(context));
    final existingListener = _listener;
    if (_stream?.key == stream.key && existingListener != null) return;

    _stopListening();
    final listener = ImageStreamListener(
      (imageInfo, synchronousCall) {
        if (!mounted) return;
        if (synchronousCall) {
          _image = imageInfo.image;
          _error = null;
          return;
        }
        setState(() {
          _image = imageInfo.image;
          _error = null;
        });
      },
      onError: (error, stackTrace) {
        if (!mounted) return;
        widget.onError();
        setState(() => _error = error);
      },
    );
    _stream = stream;
    _listener = listener;
    stream.addListener(listener);
  }

  void _stopListening() {
    final stream = _stream;
    final listener = _listener;
    if (stream != null && listener != null) {
      stream.removeListener(listener);
    }
    _stream = null;
    _listener = null;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopListening();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _visibilityKey,
      onVisibilityChanged: (info) {
        final visible = info.visibleFraction > 0;
        if (visible == _visible || !mounted) return;
        _visible = visible;
        _syncStream();
      },
      child: _error != null
          ? widget.fallback
          : RepaintBoundary(
              child: RawImage(
                image: _image,
                fit: widget.fit,
                filterQuality: widget.filterQuality,
              ),
            ),
    );
  }
}

class _ViewportAwareLottie extends StatefulWidget {
  final LottieComposition composition;

  const _ViewportAwareLottie({required this.composition});

  @override
  State<_ViewportAwareLottie> createState() => _ViewportAwareLottieState();
}

class _ViewportAwareLottieState extends State<_ViewportAwareLottie>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _controller;
  final Key _visibilityKey = UniqueKey();
  bool _visible = true;
  bool _tickerEnabled = true;
  bool _appResumed = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _appResumed =
        WidgetsBinding.instance.lifecycleState == null ||
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
    _controller = AnimationController(
      vsync: this,
      duration: widget.composition.duration,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _tickerEnabled = TickerMode.valuesOf(context).enabled;
    _syncPlayback();
  }

  @override
  void didUpdateWidget(covariant _ViewportAwareLottie oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.composition != widget.composition) {
      _controller.duration = widget.composition.duration;
    }
    _syncPlayback();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _appResumed = state == AppLifecycleState.resumed;
    _syncPlayback();
  }

  void _syncPlayback() {
    if (!mounted) return;
    if ((_controller.duration ?? Duration.zero) <= Duration.zero) {
      if (_controller.isAnimating) _controller.stop(canceled: false);
      return;
    }
    final shouldPlay = _visible && _tickerEnabled && _appResumed;
    if (shouldPlay) {
      if (!_controller.isAnimating) _controller.repeat();
    } else if (_controller.isAnimating) {
      _controller.stop(canceled: false);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _visibilityKey,
      onVisibilityChanged: (info) {
        final visible = info.visibleFraction > 0;
        if (visible == _visible) return;
        _visible = visible;
        _syncPlayback();
      },
      child: Lottie(
        composition: widget.composition,
        controller: _controller,
        fit: BoxFit.contain,
        frameRate: FrameRate.composition,
        addRepaintBoundary: true,
      ),
    );
  }
}
