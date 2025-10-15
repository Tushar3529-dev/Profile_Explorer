import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../domain/entities/user.dart';
import '../bloc/user_bloc.dart';
import '../pages/detail_page.dart';

class UserCard extends StatelessWidget {
  final User user;
  const UserCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider.value(
              value: BlocProvider.of<UserBloc>(context), // ✅ same instance
              child: DetailPage(user: user),
            ),
          ),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Hero(
              tag: '${user.name}_${user.image}',
              child: Image.network(
                user.image,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            ListTile(
              title: Text(user.name),
              subtitle: Text("${user.age}, ${user.city}"),
              trailing: BlocBuilder<UserBloc, UserState>(
                builder: (context, state) {
                  final updatedUser = (state is UserLoaded)
                      ? state.users.firstWhere(
                          (u) => u.name == user.name,
                          orElse: () => user,
                        )
                      : user;

                  return IconButton(
                    icon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      transitionBuilder: (child, anim) =>
                          ScaleTransition(scale: anim, child: child),
                      child: Icon(
                        updatedUser.isLiked
                            ? Icons.favorite
                            : Icons.favorite_border,
                        key: ValueKey<bool>(updatedUser.isLiked),
                        color: Colors.red,
                      ),
                    ),
                    onPressed: () =>
                        context.read<UserBloc>().add(ToggleLike(updatedUser)),
                  );
                },
              ),
            ),
          ],
        ),
      ).animate().fadeIn(duration: 400.ms).scale(duration: 300.ms),
    );
  }
}
