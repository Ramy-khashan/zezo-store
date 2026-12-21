import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/di.dart';
import '../../core/l10n/tr.dart';
import '../../core/locale/locale_cubit.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: authRepository.me(),
      builder: (context, snap) {
        final me = snap.data;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(me?['fullName'] ?? '…'),
              subtitle: Text(me?['email'] ?? ''),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.language),
              title: Text(tr(context, 'العربية', 'English')),
              onTap: () => context.read<LocaleCubit>().toggle(),
            ),
            ListTile(
              leading: const Icon(Icons.support_agent),
              title: Text(tr(context, 'Chat with us', 'كلّمنا')),
              onTap: () => context.push('/support'),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: Text(tr(context, 'Log out', 'تسجيل الخروج')),
              onTap: () async {
                await authRepository.logout();
                if (context.mounted) context.go('/login');
              },
            ),
          ],
        );
      },
    );
  }
}
