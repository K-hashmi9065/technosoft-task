import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:technosoft_task/core/constants/hive_constants.dart';
import 'package:technosoft_task/data/datasources/local/user_local_datasource.dart';
import 'package:technosoft_task/data/datasources/remote/user_remote_datasource.dart';
import 'package:technosoft_task/data/models/user_model.dart';
import 'package:technosoft_task/data/repositories/user_repository_impl.dart';
import 'package:technosoft_task/domain/repositories/user_repository.dart';

// Dio Provider
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio();
  dio.options.connectTimeout = const Duration(seconds: 30);
  dio.options.receiveTimeout = const Duration(seconds: 30);
  return dio;
});

// Hive Box Provider
final favoritesBoxProvider = Provider<Box<UserModel>>((ref) {
  return Hive.box<UserModel>(HiveConstants.favoritesBoxName);
});

// Remote Data Source Provider
final userRemoteDataSourceProvider = Provider<UserRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return UserRemoteDataSourceImpl(dio: dio);
});

// Local Data Source Provider
final userLocalDataSourceProvider = Provider<UserLocalDataSource>((ref) {
  final box = ref.watch(favoritesBoxProvider);
  return UserLocalDataSourceImpl(favoritesBox: box);
});

// Repository Provider
final userRepositoryProvider = Provider<UserRepository>((ref) {
  final remoteDataSource = ref.watch(userRemoteDataSourceProvider);
  final localDataSource = ref.watch(userLocalDataSourceProvider);
  return UserRepositoryImpl(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
  );
});

// Users List Provider
final usersProvider = FutureProvider<List<UserModel>>((ref) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.getUsers();
});

// Favorites Provider
final favoritesProvider = StreamProvider<List<UserModel>>((ref) {
  final box = ref.watch(favoritesBoxProvider);

  return box.watch().map((event) {
    return box.values.toList();
  });
});

// Toggle Favorite Provider
final toggleFavoriteProvider = Provider<Future<void> Function(UserModel)>((
  ref,
) {
  return (UserModel user) async {
    final repository = ref.read(userRepositoryProvider);

    if (user.isFavorite) {
      await repository.removeFavorite(user.id);
    } else {
      await repository.addFavorite(user);
    }

    // Refresh users list
    ref.invalidate(usersProvider);
  };
});

// Check if user is favorite provider
final isFavoriteProvider = FutureProvider.family<bool, String>((
  ref,
  userId,
) async {
  final repository = ref.watch(userRepositoryProvider);
  return repository.isFavorite(userId);
});
