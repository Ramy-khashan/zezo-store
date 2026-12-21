import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/di.dart';
import '../../core/locale/locale_cubit.dart';
import '../catalog/data/models.dart';

class CategoriesTab extends StatelessWidget {
  const CategoriesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final ar = context.watch<LocaleCubit>().isArabic;
    return FutureBuilder<List<Category>>(
      future: catalogRepository.categories(),
      builder: (context, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        return GridView.count(
          padding: const EdgeInsets.all(16),
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: [
            for (final c in snap.data!)
              Card(
                child: Center(child: Text(c.name(ar), style: const TextStyle(fontWeight: FontWeight.w600))),
                // TODO: open a products list filtered by category
              ),
          ],
        );
      },
    );
  }
}
