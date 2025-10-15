import 'package:profile_explorer/domain/repository/user_repo.dart';

import '../entities/user.dart';

class GetUsers {
  final UserRepository repository;
  GetUsers(this.repository);

  Future<List<User>> call() async => await repository.getUsers();
}
