import 'package:flutter/material.dart';

import '../../../../../config/theme/app_theme.dart';
import '../../../../../core/components/net_image.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/funcations/responsive.dart';
import '../../../../../core/funcations/translation.dart';
import '../../../../../core/repository/models/catalog_models.dart';

/// The one bold moment: tall photo banners with an inset brass frame, like a perfume label.
/// Wider and shorter on tablets and in landscape so it doesn't fill the screen.
class HeroCarousel extends StatefulWidget {
  const HeroCarousel({super.key, required this.banners});
  final List<PromoBanner>? banners;

  @override
  State<HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<HeroCarousel> {
  PageController? _controller;
  double? _fraction;
  int _page = 0;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final banners = widget.banners;
    if (banners != null && banners.isEmpty) return const SizedBox();
    final p = context.palette;
    return LayoutBuilder(builder: (context, c) {
      final wide = c.maxWidth >= 600;
      final fraction = wide ? (c.maxWidth >= 1000 ? .5 : .66) : .9;
      if (_fraction != fraction) {
        _controller?.dispose();
        _controller = PageController(viewportFraction: fraction, initialPage: _page);
        _fraction = fraction;
      }
      final height = wide ? (context.screenHeight * .5).clamp(280.0, 460.0) : c.maxWidth * 1.05;
      return Column(children: [
        SizedBox(
          height: height,
          child: banners == null
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: DecoratedBox(decoration: BoxDecoration(color: p.sand.withValues(alpha: .7), borderRadius: BorderRadius.circular(26))),
                )
              : PageView.builder(
                  controller: _controller,
                  padEnds: !wide,
                  itemCount: banners.length,
                  onPageChanged: (i) => setState(() => _page = i),
                  itemBuilder: (_, i) => Padding(
                    padding: EdgeInsetsDirectional.only(start: wide && i == 0 ? 20 : 6, end: 6),
                    child: _HeroCard(banner: banners[i]),
                  ),
                ),
        ),
        if (banners != null && banners.length > 1)
          Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              for (var i = 0; i < banners.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _page ? 22 : 6,
                  height: 6,
                  decoration: BoxDecoration(color: i == _page ? p.text : p.border, borderRadius: BorderRadius.circular(3)),
                ),
            ]),
          ),
      ]);
    });
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.banner});
  final PromoBanner banner;

  @override
  Widget build(BuildContext context) {
    final title = banner.title(isArabic(context));
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: Stack(fit: StackFit.expand, children: [
        NetImage(banner.imageUrl, radius: 0),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [.45, 1],
              colors: [Color(0x002A1C17), Color(0xCC2A1C17)],
            ),
          ),
        ),
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.brassLight.withValues(alpha: .85)),
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        ),
        if (title != null)
          PositionedDirectional(
            start: 32,
            end: 32,
            bottom: 34,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Container(width: 36, height: 1.5, color: AppColors.brassLight),
              const SizedBox(height: 14),
              Text(title, style: displayStyle(context, 34, color: Colors.white)),
            ]),
          ),
      ]),
    );
  }
}
