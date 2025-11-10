import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/auth/data/sources/auth_local_source.dart';
import '../../features/auth/auth/data/sources/auth_remote_source.dart';
import '../../features/auth/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/auth/presentation/providers/auth_provider.dart';
import '../../features/users/data/repositories/user_repository_impl.dart';
import '../../features/users/data/sources/user_local_source.dart';
import '../../features/users/data/sources/user_remote_source.dart';
import '../../features/users/domain/repositories/user_repository.dart';
import '../../features/users/presentation/notifiers/user_notifier.dart';
import '../network/api_client.dart';


// Core
final apiClientProvider = Provider((ref) => ApiClient(ref));

// auth
final authRemoteSourceProvider = Provider<AuthRemoteSource>(
      (ref) => AuthRemoteSourceImpl(ref.read(apiClientProvider)),
);

final authLocalSourceProvider = Provider<AuthLocalSource>(
      (ref) => AuthLocalSourceImpl(),
);

final authRepositoryProvider = Provider<AuthRepository>(
      (ref) => AuthRepositoryImpl(
    ref.read(authRemoteSourceProvider),
    ref.read(authLocalSourceProvider),
  ),
);

final authNotifierProvider =
StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.read(authRepositoryProvider));
});

// Users listing
final userRemoteSourceProvider = Provider<UserRemoteSource>((ref) {
  final api = ref.read(apiClientProvider);
  return UserRemoteSource(api);
});

final userLocalSourceProvider = Provider((ref) => UserLocalSource());

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepositoryImpl(
    ref.read(userRemoteSourceProvider),
    ref.read(userLocalSourceProvider),
  );
});

final userNotifierProvider =
StateNotifierProvider<UserNotifier, UserState>((ref) {
  return UserNotifier(ref.read(userRepositoryProvider));
});
