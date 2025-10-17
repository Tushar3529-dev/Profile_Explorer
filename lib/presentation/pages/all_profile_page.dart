import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../bloc/user_bloc.dart';
import '../widgets/user_card.dart';
import 'package:lottie/lottie.dart';

class AllProfilesPage extends StatelessWidget {
  const AllProfilesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<UserBloc, UserState>(
        builder: (context, state) {
          if (state is UserLoading) {
            return Center(
              child: Lottie.asset('assets/loading.json', width: 120),
              /*  child: CircularProgressIndicator(), */
            );
          } else if (state is UserError) {
            return Center(child: Text(state.message));
          } else if (state is UserLoaded) {
            return RefreshIndicator(
              onRefresh: () async => context.read<UserBloc>().add(FetchUsers()),
              child: MasonryGridView.count(
                crossAxisCount: 2,
                itemCount: state.users.length,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                padding: const EdgeInsets.all(12),
                itemBuilder: (context, index) =>
                    UserCard(user: state.users[index]),
              ),
            );
          }
          return Center(
            child: ElevatedButton(
              onPressed: () => context.read<UserBloc>().add(FetchUsers()),
              child: const Text("Load Profiles"),
            ),
          );
        },
      ),
    );
  }
}
