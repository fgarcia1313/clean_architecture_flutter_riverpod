import 'package:flutter_riverpod/legacy.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/get_all_users.dart';
import '../../domain/usecases/get_user_by_id.dart';
import '../../domain/usecases/create_user.dart';

class UserState {
  final bool isLoading;
  final List<UserEntity> users;
  final UserEntity? selectedUser;
  final String error;

  const UserState({required this.isLoading, required this.users, required this.selectedUser, required this.error});

  factory UserState.initial() => const UserState(isLoading: false, users: [], selectedUser: null, error: '');

  UserState copyWith({bool? isLoading, List<UserEntity>? users, UserEntity? selectedUser, String? error}) {
    return UserState(
      isLoading: isLoading ?? this.isLoading,
      users: users ?? this.users,
      selectedUser: selectedUser ?? this.selectedUser,
      error: error ?? this.error,
    );
  }
}

class UserNotifier extends StateNotifier<UserState> {
  final GetAllUsers getAllUsersUseCase;
  final GetUserById getUserByIdUseCase;
  final CreateUser createUserUseCase;

  UserNotifier(this.getAllUsersUseCase, this.getUserByIdUseCase, this.createUserUseCase) : super(UserState.initial()) {
    // Igual que el onInit() de GetX
    loadUsers();
  }

  // -----------------------------
  // 1. Obtener todos los usuarios
  // -----------------------------
  Future<void> loadUsers() async {
    try {
      state = state.copyWith(isLoading: true, error: '');

      final result = await getAllUsersUseCase();
      state = state.copyWith(users: result);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // -----------------------------
  // 2. Obtener usuario por ID
  // -----------------------------
  Future<void> loadUserById(int id) async {
    try {
      state = state.copyWith(isLoading: true, error: '');

      final user = await getUserByIdUseCase(id);
      state = state.copyWith(selectedUser: user);
    } catch (e) {
      state = state.copyWith(error: e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // -----------------------------
  // 3. Crear usuario
  // -----------------------------
  Future<void> createUser(UserEntity newUser) async {
    try {
      state = state.copyWith(isLoading: true, error: '');

      await createUserUseCase(newUser);

      // Igual que GetX → refrescamos la lista
      await loadUsers();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }
}
