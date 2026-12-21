import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/locale/locale_cubit.dart';
import '../../cart/cart_cubit.dart';
import '../data/models.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context) {
    final ar = context.watch<LocaleCubit>().isArabic;
    return FutureBuilder<Product>(
      future: catalogRepository.product(id),
      builder: (context, snap) {
        final p = snap.data;
        return Scaffold(
          appBar: AppBar(title: Text(p?.name(ar) ?? '')),
          body: p == null
              ? const Center(child: CircularProgressIndicator())
              : ListView(
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: p.images.isEmpty
                          ? Container(color: const Color(0xFFE9ECF5), child: const Icon(Icons.image_outlined, size: 64))
                          : PageView(children: [for (final img in p.images) CachedNetworkImage(imageUrl: img, fit: BoxFit.cover)]),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.name(ar), style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text('${p.finalPrice.toStringAsFixed(0)} ${ar ? 'ج.م' : 'EGP'}',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Theme.of(context).colorScheme.primary)),
                          const SizedBox(height: 16),
                          Text(p.description(ar) ?? ''),
                        ],
                      ),
                    ),
                  ],
                ),
          bottomNavigationBar: p == null
              ? null
              : SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: FilledButton.icon(
                      icon: const Icon(Icons.add_shopping_cart),
                      label: Text(tr(context, 'Add to cart', 'أضف للسلة')),
                      onPressed: p.stock > 0
                          ? () {
                              context.read<CartCubit>().add(p);
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr(context, 'Added to cart', 'اتضاف للسلة'))));
                            }
                          : null,
                    ),
                  ),
                ),
        );
      },
    );
  }
}
