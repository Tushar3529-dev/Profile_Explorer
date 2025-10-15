import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:profile_explorer/data/remote/repository/user_repo_impl.dart';
import 'package:profile_explorer/data/remote/sources/user_remote_datasources.dart';
import 'package:profile_explorer/domain/usecase/get_user.dart';
import 'package:profile_explorer/presentation/pages/home_page.dart';

import 'presentation/bloc/user_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('liked_users');

  final repository = UserRepositoryImpl(UserRemoteDataSource(Dio()));
  final getUsers = GetUsers(repository);

  runApp(MyApp(getUsers: getUsers));
}

class MyApp extends StatelessWidget {
  final GetUsers getUsers;
  const MyApp({super.key, required this.getUsers});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: BlocProvider(
        create: (_) => UserBloc(getUsers)..add(FetchUsers()),
        child: const HomeScreen(),
      ),
    );
  }
}
