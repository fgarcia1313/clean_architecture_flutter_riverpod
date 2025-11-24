import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/user_providers.dart';
import 'user_detail_page.dart';

class UserPage extends ConsumerWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(userNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: Builder(
        builder: (context) {
          // LOADING
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // ERROR
          if (state.error.isNotEmpty) {
            return Center(
              child: Text(state.error, style: const TextStyle(color: Colors.red)),
            );
          }

          // LISTA VACÍA
          if (state.users.isEmpty) {
            return const Center(child: Text("No users found"));
          }

          // LISTA DE USUARIOS
          return ListView.builder(
            itemCount: state.users.length,
            itemBuilder: (_, index) {
              final user = state.users[index];

              return ListTile(
                title: Text(user.name),
                subtitle: Text("${user.email} | WebSite: ${user.website}"),
                onTap: () async {
                  ref.read(userNotifierProvider.notifier).loadUserById(user.id);

                  //context.push('/user/${user.id}');

                  context.go('/user/${user.id}');
                },
              );
            },
          );
        },
      ),
    );
  }
}
