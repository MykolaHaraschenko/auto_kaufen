import 'package:app/l10n/l10n.dart';
import 'package:app/ui/car_details/widgets/photo_viewer.dart';
import 'package:app/ui/core/widgets/car_image.dart';
import 'package:material_ui/material_ui.dart';

/// Swipeable photos (a tap opens them full screen) with «1 / 8», back and share buttons on top and the
/// red «Verkauft» ribbon for sold cars.
class PhotoGallery extends StatefulWidget {
  const PhotoGallery({
    required this.imageUrls,
    required this.isSold,
    required this.onShare,
    super.key,
  });

  final List<String> imageUrls;
  final bool isSold;
  final VoidCallback onShare;

  @override
  State<PhotoGallery> createState() => _PhotoGalleryState();
}

class _PhotoGalleryState extends State<PhotoGallery> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final urls = widget.imageUrls;

    Widget gallery = Stack(
      fit: StackFit.expand,
      children: [
        if (urls.isEmpty)
          const CarImage(url: null)
        else
          PageView.builder(
            controller: _controller,
            itemCount: urls.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (context, i) => Semantics(
              button: true,
              label: l10n.photoOpen,
              child: GestureDetector(
                onTap: () => showPhotoViewer(
                  context,
                  imageUrls: urls,
                  initialPage: i,
                  onPageChanged: _controller.jumpToPage,
                ),
                child: CarImage(url: urls[i]),
              ),
            ),
          ),
        SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PhotoIconButton(
                  icon: Icons.arrow_back_rounded,
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onPressed: () => Navigator.maybePop(context),
                ),
                const Spacer(),
                PhotoIconButton(
                  icon: Icons.share_rounded,
                  tooltip: l10n.share,
                  onPressed: widget.onShare,
                ),
              ],
            ),
          ),
        ),
        if (urls.length > 1)
          Positioned(
            right: 16,
            bottom: 16,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colorScheme.inverseSurface.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                child: Text(
                  l10n.galleryIndicator(_page + 1, urls.length),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onInverseSurface,
                  ),
                ),
              ),
            ),
          ),
      ],
    );

    if (widget.isSold) {
      gallery = Banner(
        message: l10n.sold.toUpperCase(),
        // Top corners hold back/share, bottom-right the «1 / 8» counter.
        location: BannerLocation.bottomStart,
        color: theme.colorScheme.error,
        textStyle: theme.textTheme.labelMedium!.copyWith(
          color: theme.colorScheme.onError,
          fontWeight: FontWeight.w700,
        ),
        child: gallery,
      );
    }
    return gallery;
  }
}
