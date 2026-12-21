import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/router/app_router_key.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/router_handler.dart';
import '../../../../core/funcations/translation.dart';
import '../../../../core/funcations/validate.dart';
import '../../widget/auth_layout.dart';
import '../../widget/password_field.dart';
import '../controller/sign_up_bloc.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    for (final c in [_name, _email, _phone, _password]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    context.read<SignUpBloc>().add(SignUpSubmitted(fullName: _name.text, email: _email.text, password: _password.text, phone: _phone.text));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      builder: (context, state) => AuthLayout(
        photoHeight: .22,
        title: AppStrings.createAccountTitle.trans,
        subtitle: AppStrings.createAccountSubtitle.trans,
        children: [
          Form(
            key: _form,
            child: AutofillGroup(
              child: Column(children: [
                TextFormField(
                  controller: _name,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.name],
                  validator: Validate.name,
                  decoration: InputDecoration(labelText: AppStrings.fullName.trans, prefixIcon: const Icon(AppIcons.person)),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  validator: Validate.email,
                  decoration: InputDecoration(labelText: AppStrings.email.trans, prefixIcon: const Icon(AppIcons.email)),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.telephoneNumber],
                  decoration: InputDecoration(labelText: AppStrings.phoneOptional.trans, prefixIcon: const Icon(AppIcons.phone)),
                ),
                const SizedBox(height: 14),
                PasswordField(
                  controller: _password,
                  newPassword: true,
                  label: AppStrings.password.trans,
                  validator: Validate.newPassword,
                  onSubmitted: (_) => _submit(),
                ),
              ]),
            ),
          ),
          if (state.status == RequestStatus.failed) FormError(state.error.trans),
          const SizedBox(height: 24),
          AppButton(text: AppStrings.createAccount.trans, isLoading: state.status == RequestStatus.loading, onTap: _submit),
          const SizedBox(height: 12),
          Wrap(alignment: WrapAlignment.center, crossAxisAlignment: WrapCrossAlignment.center, children: [
            Text(AppStrings.haveAccount.trans),
            TextButton(
              onPressed: () => RouterHandler.canPop(context) ? RouterHandler.pop(context) : RouterHandler.navigate(context, AppRouterKeys.login, routerType: RouterType.goName),
              child: Text(AppStrings.signIn.trans),
            ),
          ]),
        ],
      ),
    );
  }
}
