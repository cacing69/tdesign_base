import 'package:go_router/go_router.dart';
import 'package:tdesign_base/features/authentication/presentation/screens/authhentication_screen.dart';
import 'package:tdesign_base/features/home/presentation/screens/home_main_screen.dart';

enum RouteName { init, home, authentication }

final router = GoRouter(
  routes: [
    // General Purpose Route
    GoRoute(
      path: '/',
      name: RouteName.init.name,
      builder: (context, state) => AuthhenticationScreen(),
    ),
    GoRoute(
      path: '/auth',
      name: RouteName.authentication.name,
      builder: (context, state) => AuthhenticationScreen(),
    ),
    GoRoute(
      path: '/home',
      name: RouteName.home.name,
      builder: (context, state) => HomeMainScreen(),
    ),

    // Mini Apps Route
  ],
);
