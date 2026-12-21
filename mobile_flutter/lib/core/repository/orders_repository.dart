import 'api_client.dart';
import 'api_exception.dart';
import 'models/order_models.dart';

class OrdersRepository {
  OrdersRepository(this._api);
  final ApiClient _api;

  /// TODO: move price calculation to the server (a dedicated checkout endpoint)
  /// so the client can't change totals.
  Future<String> placeOrder({
    required List<OrderItem> items,
    required double shippingFee,
    required Map<String, dynamic> address,
    String? notes,
  }) =>
      guard(() async {
        final subtotal = items.fold<double>(0, (s, i) => s + i.total);
        final res = await _api.dio.post('/orders', data: {
          'items': items.map((i) => i.toJson()).toList(),
          'subtotal': subtotal,
          'shippingFee': shippingFee,
          'total': subtotal + shippingFee,
          'paymentMethod': 'cod',
          'shippingAddress': address,
          if (notes != null && notes.isNotEmpty) 'notes': notes,
        });
        return res.data['id'] as String;
      });

  Future<List<Order>> myOrders() => guard(() async {
        final res = await _api.dio.get('/orders', queryParameters: {'limit': 50});
        return (res.data['data'] as List).map((e) => Order.fromJson(Map<String, dynamic>.from(e))).toList();
      });
}
