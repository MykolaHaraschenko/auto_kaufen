import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

/// Network photo with a calm placeholder while loading, on error and when
/// there is no photo at all.
class CarImage extends StatelessWidget {
  const CarImage({required this.url, this.fit = BoxFit.cover, super.key});

  final String? url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final placeholder = ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Center(
        child: Icon(
          Icons.directions_car_rounded,
          size: 40,
          color: scheme.outlineVariant,
        ),
      ),
    );
    final url = this.url;
    if (url == null) return placeholder;
    return CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      placeholder: (_, _) => placeholder,
      errorWidget: (_, _, _) => placeholder,
    );
  }
}

/// Round translucent icon button over a photo (back, share, bell, compare).
/// Hit area is always 48×48.
class PhotoIconButton extends StatelessWidget {
  const PhotoIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.selected = false,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      label: tooltip,
      excludeSemantics: true,
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        constraints: const BoxConstraints.tightFor(width: 48, height: 48),
        style: IconButton.styleFrom(
          backgroundColor: selected
              ? scheme.primaryContainer
              : scheme.surfaceContainerLowest.withValues(alpha: 0.95),
          foregroundColor:
              selected ? scheme.onPrimaryContainer : scheme.onSurface,
        ),
        icon: Icon(icon, size: 22),
      ),
    );
  }
}
