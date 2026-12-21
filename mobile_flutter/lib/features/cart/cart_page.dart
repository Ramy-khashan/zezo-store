import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/di.dart';
import '../../core/l10n/tr.dart';
import '../../core/locale/locale_cubit.dart';
import '../../core/network/api_client.dart';
import 'cart_cubit.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  Future<void> _checkout(BuildContext context) async {
    final cart = context.read<CartCubit>();
    // TODO: address form + coupon field. Cash on delivery for now.
    try {
      await ordersRepository.placeOrder(
        lines: cart.state,
        shippingAddress: {'city': 'Mansoura', 'street': 'TODO', 'phone': 'TODO'},
      );
      cart.clear();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(tr(context, 'Order placed!', 'تم الطلب!'))));
      }
    } catch (e) {
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ApiClient.messageOf(e))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final ar = context.watch<LocaleCubit>().isArabic;
    final lines = context.watch<CartCubit>().state;
    final cart = context.read<CartCubit>();
    if (lines.isEmpty) return Center(child: Text(tr(context, 'Your cart is empty', 'السلة فاضية')));
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: lines.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final l = lines[i];
              return Card(
                child: ListTile(
                  title: Text(l.product.name(ar)),
                  subtitle: Text('${l.total.toStringAsFixed(0)} ${ar ? 'ج.م' : 'EGP'}'),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(icon: const Icon(Icons.remove), onPressed: () => cart.setQuantity(l.product.id, l.quantity - 1)),
                    Text('${l.quantity}'),
                    IconButton(icon: const Icon(Icons.add), onPressed: () => cart.setQuantity(l.product.id, l.quantity + 1)),
                  ]),
                ),
              );
            },
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: () => _checkout(context),
              child: Text('${tr(context, 'Checkout (cash on delivery)', 'إتمام الطلب (الدفع عند الاستلام)')} · ${cart.subtotal.toStringAsFixed(0)}'),
            ),
          ),
        ),
      ],
    );
  }
}
