import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'package:profile_explorer/domain/usecase/get_user.dart';
import '../../domain/entities/user.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final GetUsers getUsers;

  UserBloc(this.getUsers) : super(UserInitial()) {
    on<FetchUsers>((event, emit) async {
      emit(UserLoading());
      try {
        final users = await getUsers();
        emit(UserLoaded(users));
      } catch (_) {
        emit(UserError('Failed to fetch users.'));
      }
    });

    on<ToggleLike>((event, emit) async {
      if (state is UserLoaded) {
        final box = Hive.box('liked_users');
        final currentState = state as UserLoaded;

        // Build a new list with updated like state
        final updatedUsers = currentState.users.map((u) {
          if (u.name == event.user.name) {
            final updatedUser = u.copyWith(isLiked: !u.isLiked);

            // ✅ Save or remove instantly in Hive
            if (updatedUser.isLiked) {
              box.put(u.name, updatedUser.toMap());
            } else {
              box.delete(u.name);
            }
            return updatedUser;
          }
          return u;
        }).toList();

        // ✅ Emit brand new state to force rebuild everywhere
        emit(UserLoaded(List<User>.from(updatedUsers)));
      }
    });
  }
}
