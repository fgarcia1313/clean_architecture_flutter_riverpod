import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

// DATA
import '../../data/datasources/user_remote_datasource.dart';
import '../../data/repositories/user_repository_impl.dart';

// DOMAIN
import '../../domain/usecases/get_all_users.dart';
import '../../domain/usecases/get_user_by_id.dart';
import '../../domain/usecases/create_user.dart';

// PRESENTATION
import '../notifiers/user_notifier.dart';

// ---------------------------------------
// 1. DATASOURCE
// ---------------------------------------
final userRemoteDatasourceProvider = Provider<UserRemoteDataSource>((ref) {
  return UserRemoteDataSourceImpl('https://jsonplaceholder.typicode.com');
});

// ---------------------------------------
// 2. REPOSITORY IMPLEMENTATION
// ---------------------------------------
final userRepositoryProvider = Provider<UserRepositoryImpl>((ref) {
  final datasource = ref.read(userRemoteDatasourceProvider);
  return UserRepositoryImpl(datasource);
});

// ---------------------------------------
// 3. USE CASES
// ---------------------------------------
final getAllUsersProvider = Provider<GetAllUsers>((ref) {
  return GetAllUsers(ref.read(userRepositoryProvider));
});

final getUserByIdProvider = Provider<GetUserById>((ref) {
  return GetUserById(ref.read(userRepositoryProvider));
});

final createUserProvider = Provider<CreateUser>((ref) {
  return CreateUser(ref.read(userRepositoryProvider));
});

// ---------------------------------------
// 4. NOTIFIER (Controller equivalente)
// ---------------------------------------
final userNotifierProvider = StateNotifierProvider<UserNotifier, UserState>((ref) {
  return UserNotifier(ref.read(getAllUsersProvider), ref.read(getUserByIdProvider), ref.read(createUserProvider));
});
