import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/glass.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/responsive.dart';
import '../../../../core/funcations/translation.dart';
import '../../../common/product/products_grid.dart';
import '../controller/search_bloc.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();

  void _query(String q) => context.read<SearchBloc>().add(SearchQueryChanged(q));

  void _suggest(String q) {
    _controller.text = q;
    _controller.selection = TextSelection.collapsed(offset: q.length);
    _query(q);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final suggestions = [AppStrings.sOud, AppStrings.sRose, AppStrings.sChrono, AppStrings.sLeather, AppStrings.sEarrings, AppStrings.sJacket];
    final top = MediaQuery.paddingOf(context).top + kToolbarHeight;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: GlassAppBar(
        titleWidget: Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: TextField(
            controller: _controller,
            autofocus: true,
            textInputAction: TextInputAction.search,
            onChanged: _query,
            onSubmitted: _query,
            decoration: InputDecoration(
              isDense: true,
              hintText: AppStrings.searchStore.trans,
              prefixIcon: const Icon(AppIcons.search),
              suffixIcon: ListenableBuilder(
                listenable: _controller,
                builder: (_, __) => _controller.text.isEmpty
                    ? const SizedBox()
                    : IconButton(
                        tooltip: AppStrings.clear.trans,
                        icon: const Icon(AppIcons.close),
                        onPressed: () {
                          _controller.clear();
                          _query('');
                        },
                      ),
              ),
            ),
          ),
        ),
      ),
      body: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          if (state.status == RequestStatus.init) {
            return ListView(padding: EdgeInsets.fromLTRB(20, top + 16, 20, 24), children: [
              Text(AppStrings.popularSearches.trans, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final s in suggestions)
                  ActionChip(label: Text(s.trans), onPressed: () => _suggest(s.trans), avatar: Icon(AppIcons.suggestion, size: 16, color: context.palette.accent)),
              ]),
            ]);
          }
          if (state.status == RequestStatus.failed) return LoadError(onRetry: () => _query(_controller.text));
          if (state.status == RequestStatus.success && state.results.isEmpty) {
            return EmptyHint(icon: AppIcons.search, title: AppStrings.noMatches.trans, body: AppStrings.noMatchesBody.trans);
          }
          return CustomScrollView(slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(20, top + 12, 20, 14),
              sliver: SliverToBoxAdapter(
                child: Text(
                  state.status == RequestStatus.loading ? ' ' : AppStrings.resultsCount.transNamed({'count': '${state.results.length}'}),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
            if (state.status == RequestStatus.loading && state.results.isEmpty)
              const ProductsGridSkeleton()
            else
              ProductsGrid(products: state.results, horizontalPadding: context.responsiveHorizontalPadding),
            SliverToBoxAdapter(child: SizedBox(height: MediaQuery.paddingOf(context).bottom + 32)),
          ]);
        },
      ),
    );
  }
}
