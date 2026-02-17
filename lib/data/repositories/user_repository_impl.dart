import 'package:technosoft_task/data/datasources/local/user_local_datasource.dart';
import 'package:technosoft_task/data/datasources/remote/user_remote_datasource.dart';
import 'package:technosoft_task/data/models/user_model.dart';
import 'package:technosoft_task/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;

  UserRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<UserModel>> getUsers() async {
    try {
      final users = await remoteDataSource.getUsers();

      // Check favorite status for each user
      for (var user in users) {
        user.isFavorite = await localDataSource.isFavorite(user.id);
      }

      return users;
    } catch (e) {
      throw Exception('Failed to get users: $e');
    }
  }

  @override
  Future<void> addFavorite(UserModel user) async {
    try {
      final updatedUser = user.copyWith(isFavorite: true);
      await localDataSource.addFavorite(updatedUser);
    } catch (e) {
      throw Exception('Failed to add favorite: $e');
    }
  }

  @override
  Future<void> removeFavorite(String userId) async {
    try {
      await localDataSource.removeFavorite(userId);
    } catch (e) {
      throw Exception('Failed to remove favorite: $e');
    }
  }

  @override
  Future<List<UserModel>> getFavorites() async {
    try {
      return await localDataSource.getFavorites();
    } catch (e) {
      throw Exception('Failed to get favorites: $e');
    }
  }

  @override
  Future<bool> isFavorite(String userId) async {
    try {
      return await localDataSource.isFavorite(userId);
    } catch (e) {
      throw Exception('Failed to check favorite: $e');
    }
  }
}
