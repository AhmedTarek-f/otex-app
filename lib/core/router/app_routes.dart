import 'package:flutter/material.dart';
import 'package:otex_app/core/router/route_names.dart';
import 'package:otex_app/presentation/filter/views/filter_view.dart';
import 'package:otex_app/presentation/otex_bottom_navigation/views/otex_bottom_navigation_view.dart';
import 'package:otex_app/presentation/profile/views/profile_view.dart';

abstract class AppRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.otexBottomNavigation:
        return MaterialPageRoute(
          builder: (_) => const OtexBottomNavigationView(),
        );

      case RouteNames.profile:
        return MaterialPageRoute(builder: (_) => const ProfileView());

      case RouteNames.filter:
        return MaterialPageRoute(builder: (_) => const FilterView());

      default:
        return null;
    }
  }
}
