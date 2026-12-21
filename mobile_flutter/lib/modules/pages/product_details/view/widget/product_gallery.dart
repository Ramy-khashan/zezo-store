import 'package:flutter/material.dart';

import '../../../../../core/components/net_image.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/repository/models/catalog_models.dart';

class ProductGallery extends StatefulWidget {
  const ProductGallery({super.key, required this.product});
  final Product product;

  @override
  State<ProductGallery> createState() => _ProductGalleryState();
}

class _ProductGalleryState extends State<ProductGallery> {
  final _pages = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final images = p.images;
    return Stack(fit: StackFit.expand, children: [
      images.length <= 1
          ? Hero(tag: 'product-${p.id}', child: NetImage(p.cover, radius: 0, iconSize: 64))
          : PageView.builder(
              controller: _pages,
              itemCount: images.length,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (_, i) => i == 0 ? Hero(tag: 'product-${p.id}', child: NetImage(images[i], radius: 0)) : NetImage(images[i], radius: 0),
            ),
      if (images.length > 1)
        Positioned(
          bottom: 16,
          left: 0,
          right: 0,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (var i = 0; i < images.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _page ? 20 : 6,
                height: 6,
                decoration: BoxDecoration(color: i == _page ? AppColors.oud : Colors.white.withValues(alpha: .8), borderRadius: BorderRadius.circular(3)),
              ),
          ]),
        ),
    ]);
  }
}
