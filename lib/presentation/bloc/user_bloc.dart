import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecase/get_user.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUsers getUsers;

  UserBloc(this.getUsers) : super(UserInitial()) {
    // 🧱 Fetch Users (API + restore local likes)
    on<FetchUsers>((event, emit) async {
      emit(UserLoading());
      try {
        final users = await getUsers(); // now returns List<User>
        final box = Hive.box('liked_users');
        final likedKeys = box.keys.toList();

        // Correctly mutate list entries so liked flags are applied
        for (var i = 0; i < users.length; i++) {
          if (likedKeys.contains(users[i].name)) {
            users[i] = users[i].copyWith(isLiked: true);
          }
        }

        emit(UserLoaded(users));
      } catch (_) {
        emit(UserError('Failed to fetch users.'));
      }
    });

    // ❤️ Toggle Like (instant update + Hive persistence)
    on<ToggleLike>((event, emit) async {
      if (state is UserLoaded) {
        final box = Hive.box('liked_users');
        final currentState = state as UserLoaded;

        final updatedUsers = currentState.users.map((u) {
          if (u.name == event.user.name) {
            final updatedUser = u.copyWith(isLiked: !u.isLiked);

            // ✅ Save or remove from Hive instantly
            if (updatedUser.isLiked) {
              box.put(updatedUser.name, updatedUser.toMap());
            } else {
              box.delete(updatedUser.name);
            }
            return updatedUser;
          }
          return u;
        }).toList();

        // ✅ Emit new state immediately (no API refetch)
        emit(UserLoaded(List<User>.from(updatedUsers)));
      }
    });
  }
}
