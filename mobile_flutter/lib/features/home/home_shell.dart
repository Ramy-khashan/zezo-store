import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/tr.dart';
import '../cart/cart_page.dart';
import '../orders/orders_page.dart';
import '../profile/profile_page.dart';
import 'categories_tab.dart';
import 'favorites_tab.dart';
import 'home_tab.dart';

/// Five tabs: home, categories, favorites, orders, profile. Cart is on the app bar.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    const tabs = [HomeTab(), CategoriesTab(), FavoritesTab(), OrdersPage(), ProfilePage()];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zezo Store'),
        actions: [
          IconButton(icon: const Icon(Icons.support_agent), onPressed: () => context.push('/support')),
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => Scaffold(appBar: AppBar(title: Text(tr(context, 'Cart', 'السلة'))), body: const CartPage()),
            )),
          ),
        ],
      ),
      body: IndexedStack(index: _index, children: tabs),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), label: tr(context, 'Home', 'الرئيسية')),
          NavigationDestination(icon: const Icon(Icons.category_outlined), label: tr(context, 'Categories', 'الأقسام')),
          NavigationDestination(icon: const Icon(Icons.favorite_border), label: tr(context, 'Favorites', 'المفضلة')),
          NavigationDestination(icon: const Icon(Icons.receipt_long_outlined), label: tr(context, 'Orders', 'طلباتي')),
          NavigationDestination(icon: const Icon(Icons.person_outline), label: tr(context, 'Profile', 'حسابي')),
        ],
      ),
    );
  }
}
