import '../../../core/network/api_client.dart';
import '../../cart/cart_cubit.dart';

class OrdersRepository {
  OrdersRepository(this._api);
  final ApiClient _api;

  /// TODO: move price calculation to the server (a dedicated checkout endpoint)
  /// so the client can't change totals.
  Future<void> placeOrder({required List<CartLine> lines, required Map<String, dynamic> shippingAddress}) async {
    final subtotal = lines.fold<double>(0, (s, l) => s + l.total);
    await _api.dio.post('/orders', data: {
      'items': [
        for (final l in lines) {'productId': l.product.id, 'quantity': l.quantity, 'unitPrice': l.product.finalPrice},
      ],
      'subtotal': subtotal,
      'total': subtotal,
      'paymentMethod': 'cod',
      'shippingAddress': shippingAddress,
    });
  }

  Future<List<Map<String, dynamic>>> myOrders() async {
    final res = await _api.dio.get('/orders', queryParameters: {'limit': 50});
    return (res.data['data'] as List).cast<Map<String, dynamic>>();
  }
}
