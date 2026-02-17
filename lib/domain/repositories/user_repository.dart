import 'package:technosoft_task/data/models/user_model.dart';

abstract class UserRepository {
  Future<List<UserModel>> getUsers();
  Future<void> addFavorite(UserModel user);
  Future<void> removeFavorite(String userId);
  Future<List<UserModel>> getFavorites();
  Future<bool> isFavorite(String userId);
}
