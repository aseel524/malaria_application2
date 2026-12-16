import 'package:go_router/go_router.dart';
import 'LoginPage.dart';
import 'CheckMalariaPage.dart';
import 'MalariaInfoPage.dart';
import 'HomePage.dart';

//Move from page to another

final GoRouter appRouter = GoRouter(
  initialLocation:'/',
  routes:[
    GoRoute(
      path: '/',
      builder: ((context, state) => const LoginPage()),
    ),
    GoRoute(
      path: '/home',
      builder: ((context, state) => const Homepage()),
    ),
    GoRoute(
      path: '/home/MalariaCheck',
      builder: ((context, state) => const CheckMalaria()),
    ),
    GoRoute(
      path: '/home/info',
      builder: ((context, state) => const Malariainfopage()),
    ),
  ],
);