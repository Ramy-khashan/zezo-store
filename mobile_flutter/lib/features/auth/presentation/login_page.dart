import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/network/api_client.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  Future<void> _submit() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await authRepository.login(_email.text.trim(), _password.text);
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
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 48),
            Text('Zezo Store', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(tr(context, 'Welcome back', 'أهلاً بيك تاني')),
            const SizedBox(height: 32),
            TextField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: InputDecoration(labelText: tr(context, 'Email', 'البريد الإلكتروني'))),
            const SizedBox(height: 16),
            TextField(controller: _password, obscureText: true, decoration: InputDecoration(labelText: tr(context, 'Password', 'كلمة المرور'))),
            if (_error != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(_error!, style: const TextStyle(color: Colors.red))),
            const SizedBox(height: 24),
            FilledButton(onPressed: _loading ? null : _submit, child: Text(_loading ? '...' : tr(context, 'Sign in', 'تسجيل الدخول'))),
            TextButton(onPressed: () => context.go('/register'), child: Text(tr(context, 'Create an account', 'إنشاء حساب جديد'))),
          ],
        ),
      ),
    );
  }
}
