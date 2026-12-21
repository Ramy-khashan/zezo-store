import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/l10n/tr.dart';
import '../favorites/favorites_cubit.dart';

class FavoritesTab extends StatelessWidget {
  const FavoritesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final ids = context.watch<FavoritesCubit>().state;
    // TODO: load the favorite products by id and show them with ProductsGrid.
    return Center(child: Text(ids.isEmpty ? tr(context, 'No favorites yet', 'مفيش مفضلة لسه') : '${ids.length}'));
  }
}
