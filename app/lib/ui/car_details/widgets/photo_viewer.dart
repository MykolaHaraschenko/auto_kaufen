import 'package:app/l10n/l10n.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the photos full screen, starting with [initialPage].
/// [onPageChanged] keeps the gallery below on the same photo.
Future<void> showPhotoViewer(
  BuildContext context, {
  required List<String> imageUrls,
  required int initialPage,
  required ValueChanged<int> onPageChanged,
}) => Navigator.of(context, rootNavigator: true).push<void>(
  PageRouteBuilder(
    fullscreenDialog: true,
    pageBuilder: (_, _, _) => PhotoViewer(
      imageUrls: imageUrls,
      initialPage: initialPage,
      onPageChanged: onPageChanged,
    ),
    transitionsBuilder: (_, animation, _, child) =>
        FadeTransition(opacity: animation, child: child),
  ),
);

/// Whole photos on black: swipe between them, pinch or double tap to zoom.
class PhotoViewer extends StatefulWidget {
  const PhotoViewer({
    required this.imageUrls,
    required this.initialPage,
    required this.onPageChanged,
    super.key,
  });

  final List<String> imageUrls;
  final int initialPage;
  final ValueChanged<int> onPageChanged;

  @override
  State<PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<PhotoViewer> {
  late final _controller = PageController(initialPage: widget.initialPage);
  late int _page = widget.initialPage;
  bool _isZoomed = false;
  int _fingers = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _fingersChanged(int change) =>
      setState(() => _fingers = (_fingers + change).clamp(0, 10));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final urls = widget.imageUrls;
    // A zoomed photo is moved, and a pinch must not turn the page.
    final canSwipe = !_isZoomed && _fingers < 2;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Listener(
              onPointerDown: (_) => _fingersChanged(1),
              onPointerUp: (_) => _fingersChanged(-1),
              onPointerCancel: (_) => _fingersChanged(-1),
              child: PageView.builder(
                controller: _controller,
                physics: canSwipe ? null : const NeverScrollableScrollPhysics(),
                itemCount: urls.length,
                onPageChanged: (i) {
                  setState(() {
                    _page = i;
                    _isZoomed = false;
                  });
                  widget.onPageChanged(i);
                },
                itemBuilder: (_, i) => _ZoomablePhoto(
                  // A photo that is left goes back to its normal size.
                  key: ValueKey((i, i == _page)),
                  url: urls[i],
                  label: l10n.galleryIndicator(i + 1, urls.length),
                  onZoomChanged: (isZoomed) {
                    if (i == _page) setState(() => _isZoomed = isZoomed);
                  },
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    children: [
                      const SizedBox(width: 48),
                      Expanded(
                        child: Text(
                          urls.length > 1
                              ? l10n.galleryIndicator(_page + 1, urls.length)
                              : '',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(color: Colors.white),
                        ),
                      ),
                      IconButton(
                        tooltip: l10n.close,
                        onPressed: () => Navigator.pop(context),
                        style: IconButton.styleFrom(
                          minimumSize: const Size.square(48),
                          backgroundColor: Colors.black54,
                          foregroundColor: Colors.white,
                        ),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ZoomablePhoto extends StatefulWidget {
  const _ZoomablePhoto({
    required this.url,
    required this.label,
    required this.onZoomChanged,
    super.key,
  });

  final String url;
  final String label;
  final ValueChanged<bool> onZoomChanged;

  @override
  State<_ZoomablePhoto> createState() => _ZoomablePhotoState();
}

class _ZoomablePhotoState extends State<_ZoomablePhoto> {
  static const _doubleTapScale = 2.5;

  final _transform = TransformationController();
  Offset _tapPosition = Offset.zero;
  bool _isZoomed = false;

  @override
  void initState() {
    super.initState();
    _transform.addListener(_onTransform);
  }

  @override
  void dispose() {
    _transform.dispose();
    super.dispose();
  }

  void _onTransform() {
    final isZoomed = _transform.value.getMaxScaleOnAxis() > 1.01;
    if (isZoomed == _isZoomed) return;
    setState(() => _isZoomed = isZoomed);
    widget.onZoomChanged(isZoomed);
  }

  /// Zooms in on the tapped spot, or back out.
  void _toggleZoom() {
    if (_isZoomed) {
      _transform.value = Matrix4.identity();
      return;
    }
    final shift = _tapPosition * (1 - _doubleTapScale);
    _transform.value = Matrix4.identity()
      ..translateByDouble(shift.dx, shift.dy, 0, 1)
      ..scaleByDouble(_doubleTapScale, _doubleTapScale, 1, 1);
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onDoubleTapDown: (details) => _tapPosition = details.localPosition,
    onDoubleTap: _toggleZoom,
    child: InteractiveViewer(
      transformationController: _transform,
      maxScale: 5,
      minScale: 1,
      panEnabled: _isZoomed,
      child: Semantics(
        image: true,
        label: widget.label,
        child: CachedNetworkImage(
          imageUrl: widget.url,
          fit: BoxFit.contain,
          width: double.infinity,
          height: double.infinity,
          placeholder: (_, _) => const Center(
            child: CircularProgressIndicator(color: Colors.white),
          ),
          errorWidget: (_, _, _) => const Icon(
            Icons.directions_car_rounded,
            size: 56,
            color: Colors.white38,
          ),
        ),
      ),
    ),
  );
}
