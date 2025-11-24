import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/user_providers.dart';

class UserDetailPage extends ConsumerWidget {
  final int id;
  const UserDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(userNotifierProvider);

    final user = state.selectedUser;

    return Scaffold(
      appBar: AppBar(title: const Text("User Detail")),
      body: Builder(
        builder: (_) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (user == null) {
            return const Center(child: Text("No user selected"));
          }

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("ID: ${user.id}", style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 10),
                Text("Name: ${user.name}", style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 10),
                Text("Email: ${user.email}", style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                Text("WebSite: ${user.website}", style: const TextStyle(fontSize: 18)),
              ],
            ),
          );
        },
      ),
    );
  }
}
