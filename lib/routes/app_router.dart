import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../presentation/pages/user_detail_page.dart';
import '../presentation/pages/user_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/users',
    routes: [
      GoRoute(path: '/users', builder: (_, __) => const UserPage()),
      GoRoute(
        path: '/user/:id',
        builder: (_, state) => UserDetailPage(id: int.parse(state.pathParameters['id']!)),
      ),
    ],
  );
});
