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
import '../controller/sign_in_bloc.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    context.read<SignInBloc>().add(SignInSubmitted(_email.text, _password.text));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignInBloc, SignInState>(
      builder: (context, state) => AuthLayout(
        title: AppStrings.welcomeBack.trans,
        subtitle: AppStrings.signInSubtitle.trans,
        children: [
          Form(
            key: _form,
            child: AutofillGroup(
              child: Column(children: [
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  validator: Validate.email,
                  decoration: InputDecoration(labelText: AppStrings.email.trans, prefixIcon: const Icon(AppIcons.email)),
                ),
                const SizedBox(height: 14),
                PasswordField(controller: _password, label: AppStrings.password.trans, validator: Validate.password, onSubmitted: (_) => _submit()),
              ]),
            ),
          ),
          if (state.status == RequestStatus.failed) FormError(state.error.trans),
          const SizedBox(height: 24),
          AppButton(text: AppStrings.signIn.trans, isLoading: state.status == RequestStatus.loading, onTap: _submit),
          const SizedBox(height: 12),
          Wrap(alignment: WrapAlignment.center, crossAxisAlignment: WrapCrossAlignment.center, children: [
            Text(AppStrings.newToZezo.trans),
            TextButton(
              onPressed: () => RouterHandler.navigate(context, AppRouterKeys.register),
              child: Text(AppStrings.createAnAccount.trans),
            ),
          ]),
        ],
      ),
    );
  }
}
