import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/locale/locale_cubit.dart';
import '../../favorites/favorites_cubit.dart';
import '../data/models.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    final ar = context.watch<LocaleCubit>().isArabic;
    final fav = context.watch<FavoritesCubit>().state.contains(product.id);
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => context.push('/product/${product.id}'),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  product.images.isEmpty
                      ? Container(color: const Color(0xFFE9ECF5), child: const Icon(Icons.image_outlined, size: 40))
                      : CachedNetworkImage(imageUrl: product.images.first, fit: BoxFit.cover),
                  PositionedDirectional(
                    top: 4,
                    end: 4,
                    child: IconButton(
                      icon: Icon(fav ? Icons.favorite : Icons.favorite_border, color: fav ? Colors.red : null),
                      onPressed: () => context.read<FavoritesCubit>().toggle(product.id),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name(ar), maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text('${product.finalPrice.toStringAsFixed(0)} ${ar ? 'ج.م' : 'EGP'}',
                      style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
