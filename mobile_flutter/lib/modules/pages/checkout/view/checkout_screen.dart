import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/router/app_router_key.dart';
import '../../../../config/theme/app_theme.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/glass.dart';
import '../../../../core/components/net_image.dart';
import '../../../../core/components/price_tag.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/format.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../../../../core/funcations/validate.dart';
import '../../cart/controller/cart_bloc.dart';
import '../controller/checkout_bloc.dart';

/// Address form and order summary. Side by side on wide screens.
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _city = TextEditingController();
  final _street = TextEditingController();
  final _notes = TextEditingController();

  @override
  void dispose() {
    for (final c in [_name, _phone, _city, _street, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit(CartState cart) {
    if (!_form.currentState!.validate()) return;
    context.read<CheckoutBloc>().add(CheckoutSubmitted(
          items: [for (final l in cart.lines) l.toOrderItem()],
          shippingFee: cart.shipping,
          address: {'name': _name.text.trim(), 'phone': _phone.text.trim(), 'city': _city.text.trim(), 'street': _street.text.trim()},
          notes: _notes.text.trim(),
        ));
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartBloc>().state;
    return BlocConsumer<CheckoutBloc, CheckoutState>(
      listenWhen: (a, b) => a.status != b.status || a.profile != b.profile,
      listener: (context, state) {
        if (state.profile != null) {
          if (_name.text.isEmpty) _name.text = state.profile!.fullName;
          if (_phone.text.isEmpty) _phone.text = state.profile!.phone ?? '';
        }
        if (state.status == RequestStatus.success && state.orderId != null) {
          context.read<CartBloc>().add(const CartCleared());
          RouterHandler.navigate(context, AppRouterKeys.orderPlaced, routerType: RouterType.goName, queryParameters: {'id': state.orderId!});
        }
        if (state.status == RequestStatus.failed) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error.trans)));
        }
      },
      builder: (context, state) {
        final form = _AddressForm(form: _form, name: _name, phone: _phone, city: _city, street: _street, notes: _notes);
        final summary = _OrderSummary(cart: cart);
        final button = AppButton(
          text: '${AppStrings.placeOrder.trans}  ·  ${money(cart.total)}',
          isLoading: state.status == RequestStatus.loading,
          onTap: cart.isEmpty ? null : () => _submit(cart),
        );
        return Scaffold(
          appBar: AppBar(title: Text(AppStrings.checkout.trans)),
          body: LayoutBuilder(builder: (context, c) {
            if (c.maxWidth >= 760) {
              return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(24, 8, 12, 24), child: form)),
                SizedBox(
                  width: 380,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(12, 8, 24, 24),
                    child: SafeArea(
                      left: false,
                      child: Glass(
                        borderRadius: BorderRadius.circular(AppRadius.card),
                        padding: const EdgeInsets.all(20),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [summary, const SizedBox(height: 16), button]),
                      ),
                    ),
                  ),
                ),
              ]);
            }
            return ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 24), children: [form, const SizedBox(height: 28), summary]);
          }),
          bottomNavigationBar: LayoutBuilder(
            builder: (context, c) => MediaQuery.sizeOf(context).width >= 760
                ? const SizedBox.shrink()
                : SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(16, 8, 16, 12), child: button)),
          ),
        );
      },
    );
  }
}

class _AddressForm extends StatelessWidget {
  const _AddressForm({required this.form, required this.name, required this.phone, required this.city, required this.street, required this.notes});
  final GlobalKey<FormState> form;
  final TextEditingController name, phone, city, street, notes;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Form(
      key: form,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(AppStrings.deliveryAddress.trans, style: displayStyle(context, 20)),
        const SizedBox(height: 14),
        TextFormField(controller: name, validator: Validate.required, textInputAction: TextInputAction.next, autofillHints: const [AutofillHints.name],
            decoration: InputDecoration(labelText: AppStrings.fullName.trans)),
        const SizedBox(height: 12),
        TextFormField(
          controller: phone,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.telephoneNumber],
          validator: Validate.phone,
          decoration: InputDecoration(labelText: AppStrings.phone.trans, helperText: AppStrings.phoneHelper.trans),
        ),
        const SizedBox(height: 12),
        TextFormField(controller: city, validator: Validate.required, textInputAction: TextInputAction.next, decoration: InputDecoration(labelText: AppStrings.city.trans)),
        const SizedBox(height: 12),
        TextFormField(controller: street, validator: Validate.required, textInputAction: TextInputAction.next, decoration: InputDecoration(labelText: AppStrings.street.trans)),
        const SizedBox(height: 12),
        TextFormField(controller: notes, maxLines: 2, decoration: InputDecoration(labelText: AppStrings.notesOptional.trans)),
        const SizedBox(height: 28),
        Text(AppStrings.payment.trans, style: displayStyle(context, 20)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(border: Border.all(color: p.text, width: 1.4), borderRadius: BorderRadius.circular(AppRadius.control)),
          child: Row(children: [
            Icon(AppIcons.cash, color: p.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(AppStrings.cod.trans, style: Theme.of(context).textTheme.titleSmall),
                Text(AppStrings.cardSoon.trans, style: Theme.of(context).textTheme.bodySmall),
              ]),
            ),
            Icon(AppIcons.radioOn, color: p.text),
          ]),
        ),
      ]),
    );
  }
}

class _OrderSummary extends StatelessWidget {
  const _OrderSummary({required this.cart});
  final CartState cart;

  @override
  Widget build(BuildContext context) {
    final ar = isArabic(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(AppStrings.orderSummary.trans, style: displayStyle(context, 20)),
      const SizedBox(height: 12),
      for (final l in cart.lines)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(children: [
            SizedBox(width: 48, height: 60, child: NetImage(l.product.cover, radius: 10, iconSize: 18)),
            const SizedBox(width: 12),
            Expanded(child: Text('${l.product.name(ar)}  ×${l.quantity}', maxLines: 2, overflow: TextOverflow.ellipsis)),
            const SizedBox(width: 8),
            Text(money(l.total), style: const TextStyle(fontWeight: FontWeight.w600)),
          ]),
        ),
      const SizedBox(height: 8),
      const Divider(),
      const SizedBox(height: 8),
      SummaryRow(label: AppStrings.subtotal.trans, value: money(cart.subtotal)),
      SummaryRow(label: AppStrings.delivery.trans, value: cart.shipping == 0 ? AppStrings.free.trans : money(cart.shipping)),
      SummaryRow(label: AppStrings.total.trans, value: money(cart.total), strong: true),
    ]);
  }
}
