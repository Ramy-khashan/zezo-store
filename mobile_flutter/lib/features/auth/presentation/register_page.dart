import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/network/api_client.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  Future<void> _submit() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await authRepository.register(_name.text.trim(), _email.text.trim(), _password.text, _phone.text.trim());
      if (mounted) context.go('/');
    } catch (e) {
      setState(() => _error = ApiClient.messageOf(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'Create account', 'إنشاء حساب'))),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          TextField(controller: _name, decoration: InputDecoration(labelText: tr(context, 'Full name', 'الاسم بالكامل'))),
          const SizedBox(height: 16),
          TextField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: InputDecoration(labelText: tr(context, 'Email', 'البريد الإلكتروني'))),
          const SizedBox(height: 16),
          TextField(controller: _phone, keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: tr(context, 'Phone', 'رقم الموبايل'))),
          const SizedBox(height: 16),
          TextField(controller: _password, obscureText: true, decoration: InputDecoration(labelText: tr(context, 'Password (8+ characters)', 'كلمة المرور (8 حروف على الأقل)'))),
          if (_error != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(_error!, style: const TextStyle(color: Colors.red))),
          const SizedBox(height: 24),
          FilledButton(onPressed: _loading ? null : _submit, child: Text(tr(context, 'Create account', 'إنشاء الحساب'))),
        ],
      ),
    );
  }
}
