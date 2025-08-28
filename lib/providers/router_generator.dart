import 'dart:async';

import 'package:encryptdecrypt/providers/db.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../screens/home_page.dart';
import '../screens/login.dart';
import '../screens/signup.dart';
import 'auth.dart';

GoRouter routerGenerator() {
  return GoRouter(
    initialLocation: Routes.home.path,
    refreshListenable: AuthNotifier(),
    redirect: (BuildContext context, GoRouterState state) {
      final isOnLogin = state.fullPath == Routes.login.path;
      final isOnSignUp = state.fullPath == Routes.signup.path;
      final isLoggedIn = AuthNotifier.isLoggedIn;

      if (!isOnLogin && !isOnSignUp && !isLoggedIn) return Routes.login.path;
      if ((isOnLogin || isOnSignUp) && isLoggedIn) return Routes.home.path;

      return state.fullPath;
    },
    routes: [
      GoRoute(
        path: Routes.home.path,
        name: Routes.home.name,
        builder: (context, state) => const Home(),
      ),
      GoRoute(
        path: Routes.login.path,
        name: Routes.login.name,
        builder: (context, state) => const Login(),
      ),
      GoRoute(
        path: Routes.signup.path,
        name: Routes.signup.name,
        builder: (context, state) => SignUp(),
      ),
    ],
  );
}

enum Routes {
  home(path: '/'),
  login(path: '/login'),
  signup(path: '/signup');

  const Routes({required this.path});

  final String path;
}

class AuthNotifier extends ChangeNotifier {
  AuthNotifier() {
    _authStateChanges = Auth.authStateChanges().listen((User? user) {
      evaluateAuthStateChanges(user);
    });
  }

  late StreamSubscription<User?> _authStateChanges;
  static late bool isLoggedIn;

  Future<void> evaluateAuthStateChanges(User? user) async {
    isLoggedIn = user != null;

    if (user != null && await FirebaseDB.isUserNew(user.uid)) {
      await Auth.createUser();
      notifyListeners();
    } else {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _authStateChanges.cancel();
    super.dispose();
  }
}

class backButtonDispatcher extends RootBackButtonDispatcher {
  final BuildContext context;

  backButtonDispatcher(this.context);

  @override
  Future<bool> didPopRoute() async {
    if (context.canPop()) {
      context.pop();
      return true;
    }
    return false;
  }
}
