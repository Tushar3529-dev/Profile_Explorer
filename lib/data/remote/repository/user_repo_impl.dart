import 'package:profile_explorer/data/remote/sources/user_remote_datasources.dart';
import 'package:profile_explorer/domain/entities/user.dart';
import 'package:profile_explorer/domain/repository/user_repo.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;
  UserRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<User>> getUsers() => remoteDataSource.getUsers();
}
