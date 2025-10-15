import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'injections.config.dart'; // 👈 this matches your filename

final getIt = GetIt.instance;

@injectableInit // 👈 must be lowercase
void configureDependencies() => getIt.init();
