import 'package:go_router/go_router.dart';
import 'package:fake_online_store/screens/home_screen.dart';
import 'package:fake_online_store/screens/login_screen.dart';
import 'package:provider/provider.dart';

final appRouter = Provider<GoRouter>(
  create: (_) => GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/login', builder: (context, state) => LoginScreen()),
      GoRoute(
        path: '/home',
        builder: (context, state) => HomeScreen(username: state.uri.queryParameters['username'] ?? ''),
      ),
    ],
  ),
);
