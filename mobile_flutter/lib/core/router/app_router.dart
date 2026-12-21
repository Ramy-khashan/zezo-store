import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/login_page.dart';
import '../../features/auth/presentation/register_page.dart';
import '../../features/catalog/presentation/product_details_page.dart';
import '../../features/chat/presentation/support_chat_page.dart';
import '../../features/home/home_shell.dart';
import '../di.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  redirect: (context, state) async {
    final loggedIn = await tokenStorage.read() != null;
    final onAuth = state.matchedLocation == '/login' || state.matchedLocation == '/register';
    if (!loggedIn && !onAuth) return '/login';
    if (loggedIn && onAuth) return '/';
    return null;
  },
  routes: [
    GoRoute(path: '/login', builder: (_, __) => const LoginPage()),
    GoRoute(path: '/register', builder: (_, __) => const RegisterPage()),
    GoRoute(path: '/', builder: (_, __) => const HomeShell()),
    GoRoute(path: '/product/:id', builder: (_, s) => ProductDetailsPage(id: s.pathParameters['id']!)),
    GoRoute(path: '/support', builder: (_, __) => const SupportChatPage()),
  ],
);
