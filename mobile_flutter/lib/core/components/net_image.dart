import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_icons.dart';

/// Photo on a sand well, so loading and missing images keep the layout.
class NetImage extends StatelessWidget {
  const NetImage(this.url, {super.key, this.radius = AppRadius.image, this.fit = BoxFit.cover, this.iconSize = 32});
  final String? url;
  final double radius;
  final BoxFit fit;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final placeholder = ColoredBox(
      color: p.sand,
      child: Center(child: Icon(AppIcons.image, size: iconSize, color: p.accent.withValues(alpha: .6))),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: url == null || url!.isEmpty
          ? placeholder
          : CachedNetworkImage(
              imageUrl: url!,
              fit: fit,
              fadeInDuration: const Duration(milliseconds: 220),
              placeholder: (_, __) => ColoredBox(color: p.sand),
              errorWidget: (_, __, ___) => placeholder,
            ),
    );
  }
}
