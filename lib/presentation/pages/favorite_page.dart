import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../../domain/entities/user.dart';
import '../widgets/user_card.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  late Box box;

  @override
  void initState() {
    super.initState();
    box = Hive.box('liked_users');

    // Automatically rebuild when data changes
    box.watch().listen((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final likedUsers = box.values
        .map((e) => User.fromMap(Map<String, dynamic>.from(e)))
        .toList();

    if (likedUsers.isEmpty) {
      return const Center(child: Text('No favorites yet ❤️'));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: likedUsers.length,
      itemBuilder: (context, index) {
        final user = likedUsers[index];
        return UserCard(user: user);
      },
    );
  }
}
