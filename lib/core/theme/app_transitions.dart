import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class AppTransitions {
  static Page<T> cupertinoPage<T>(Widget child, GoRouterState state) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      transitionDuration: const Duration(milliseconds: 250),
      child: child,
      transitionsBuilder: (context, animation, secondary, child) {
        return CupertinoPageTransition(
          linearTransition: true,
          primaryRouteAnimation: animation,
          secondaryRouteAnimation: secondary,
          child: child,
        );
      },
    );
  }

  static CustomTransitionPage<T> fade<T>(Widget child, GoRouterState state) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      transitionDuration: const Duration(milliseconds: 250),
      reverseTransitionDuration: const Duration(milliseconds: 250),
      child: child,
      transitionsBuilder: (context, animation, secondary, child) {
        final fade = CurvedAnimation(parent: animation, curve: Curves.easeOut);

        return FadeTransition(
          opacity: fade,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.98, end: 1.0).animate(fade),
            child: child,
          ),
        );
      },
    );
  }
}
