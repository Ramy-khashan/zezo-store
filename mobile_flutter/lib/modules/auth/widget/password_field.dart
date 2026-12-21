import 'package:flutter/material.dart';

import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/funcations/translation.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({super.key, required this.controller, required this.label, this.validator, this.onSubmitted, this.newPassword = false});
  final TextEditingController controller;
  final String label;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onSubmitted;
  final bool newPassword;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) => TextFormField(
        controller: widget.controller,
        obscureText: _hidden,
        validator: widget.validator,
        onFieldSubmitted: widget.onSubmitted,
        textInputAction: TextInputAction.done,
        autofillHints: [widget.newPassword ? AutofillHints.newPassword : AutofillHints.password],
        decoration: InputDecoration(
          labelText: widget.label,
          prefixIcon: const Icon(AppIcons.lock),
          suffixIcon: IconButton(
            tooltip: (_hidden ? AppStrings.showPassword : AppStrings.hidePassword).trans,
            icon: Icon(_hidden ? AppIcons.eye : AppIcons.eyeOff),
            onPressed: () => setState(() => _hidden = !_hidden),
          ),
        ),
      );
}
