import 'package:flutter/material.dart';

import '../../core/di.dart';
import '../../core/l10n/tr.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: ordersRepository.myOrders(),
      builder: (context, snap) {
        if (!snap.hasData) return const Center(child: CircularProgressIndicator());
        final orders = snap.data!;
        if (orders.isEmpty) return Center(child: Text(tr(context, 'No orders yet', 'مفيش طلبات لسه')));
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: orders.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, i) {
            final o = orders[i];
            return Card(
              child: ListTile(
                title: Text('#${o['id'].toString().substring(0, 8)}'),
                subtitle: Text(o['createdAt'].toString().substring(0, 10)),
                trailing: Chip(label: Text(o['status'])),
              ),
            );
          },
        );
      },
    );
  }
}
