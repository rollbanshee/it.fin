import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class AppTransitions {
  static Page<T> cupertinoPage<T>(Widget child, GoRouterState state) {
    return CustomTransitionPage<T>(
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return CupertinoPageTransition(
          primaryRouteAnimation: animation,
          secondaryRouteAnimation: secondaryAnimation,
          linearTransition: true,
          child: child,
        );
      },
    );
  }
}
