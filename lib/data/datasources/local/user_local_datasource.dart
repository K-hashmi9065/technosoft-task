import 'package:hive_flutter/hive_flutter.dart';
import 'package:technosoft_task/data/models/user_model.dart';

abstract class UserLocalDataSource {
  Future<void> addFavorite(UserModel user);
  Future<void> removeFavorite(String userId);
  Future<List<UserModel>> getFavorites();
  Future<bool> isFavorite(String userId);
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  final Box<UserModel> favoritesBox;

  UserLocalDataSourceImpl({required this.favoritesBox});

  @override
  Future<void> addFavorite(UserModel user) async {
    try {
      await favoritesBox.put(user.id, user);
    } catch (e) {
      throw Exception('Failed to add favorite: $e');
    }
  }

  @override
  Future<void> removeFavorite(String userId) async {
    try {
      await favoritesBox.delete(userId);
    } catch (e) {
      throw Exception('Failed to remove favorite: $e');
    }
  }

  @override
  Future<List<UserModel>> getFavorites() async {
    try {
      return favoritesBox.values.toList();
    } catch (e) {
      throw Exception('Failed to get favorites: $e');
    }
  }

  @override
  Future<bool> isFavorite(String userId) async {
    try {
      return favoritesBox.containsKey(userId);
    } catch (e) {
      throw Exception('Failed to check favorite: $e');
    }
  }
}
