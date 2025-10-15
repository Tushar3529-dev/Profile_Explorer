import 'package:dio/dio.dart';
import 'package:profile_explorer/data/remote/model/user_model.dart';

class UserRemoteDataSource {
  final Dio dio;
  UserRemoteDataSource(this.dio);

  Future<List<UserModel>> getUsers() async {
    final response = await dio.get('https://randomuser.me/api/?results=20');
    if (response.statusCode == 200) {
      final List users = response.data['results'];
      return users.map((e) => UserModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }
}
