part of 'user_bloc.dart';

abstract class UserEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchUsers extends UserEvent {}

class ToggleLike extends UserEvent {
  final User user;
  ToggleLike(this.user);

  @override
  List<Object?> get props => [user];
}
