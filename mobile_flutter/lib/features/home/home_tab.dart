import 'package:flutter/material.dart';

import '../../core/di.dart';
import '../../core/l10n/tr.dart';
import '../catalog/data/models.dart';
import '../catalog/presentation/products_grid.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  late Future<List<Product>> _products = catalogRepository.products();
  final _search = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async => setState(() => _products = catalogRepository.products(search: _search.text)),
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: TextField(
                controller: _search,
                textInputAction: TextInputAction.search,
                onSubmitted: (q) => setState(() => _products = catalogRepository.products(search: q)),
                decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: tr(context, 'Search perfumes, watches…', 'دوّر على عطور، ساعات…')),
              ),
            ),
          ),
          // TODO: banners carousel from catalogRepository.banners()
          FutureBuilder<List<Product>>(
            future: _products,
            builder: (context, snap) {
              if (!snap.hasData) return const SliverFillRemaining(child: Center(child: CircularProgressIndicator()));
              return SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 16), sliver: ProductsGrid(products: snap.data!));
            },
          ),
        ],
      ),
    );
  }
}
