import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/entities/user.dart';
import '../bloc/user_bloc.dart';

class DetailPage extends StatelessWidget {
  final User user;
  const DetailPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // --- Full Image with Hero Animation ---
          Hero(
            tag:
                '${user.name}_${user.image}', // ✅ use same unique tag as UserCard
            child: Image.network(
              user.image,
              width: size.width,
              height: size.height,
              fit: BoxFit.cover,
            ),
          ),

          // --- Gradient Overlay ---
          Container(
            width: size.width,
            height: size.height,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.center,
                colors: [Colors.black87, Colors.transparent],
              ),
            ),
          ),

          // --- Info Card (Name, Location, Heart Icon) ---
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // --- User Info ---
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "${user.name}, ${user.age}",
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Location",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Text(
                        "${user.city}, ${user.country}",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                // --- Like Button (Instant Sync with Bloc) ---
                BlocBuilder<UserBloc, UserState>(
                  buildWhen: (previous, current) => current is UserLoaded,
                  builder: (context, state) {
                    final updatedUser = (state is UserLoaded)
                        ? state.users.firstWhere(
                            (u) => u.name == user.name,
                            orElse: () => user,
                          )
                        : user;

                    return IconButton(
                      iconSize: 32,
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, anim) =>
                            ScaleTransition(scale: anim, child: child),
                        child: Icon(
                          updatedUser.isLiked
                              ? Icons.favorite
                              : Icons.favorite_border,
                          key: ValueKey<bool>(updatedUser.isLiked),
                          color: updatedUser.isLiked
                              ? Colors.redAccent
                              : Colors.grey,
                        ),
                      ),
                      onPressed: () {
                        context.read<UserBloc>().add(ToggleLike(updatedUser));
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
