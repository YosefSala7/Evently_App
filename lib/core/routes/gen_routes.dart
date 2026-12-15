import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/features/add_event/presenter/screens/add_event_screen.dart';
import 'package:evently/features/auth/forgot_password.dart';
import 'package:evently/features/auth/sign_in_view.dart';
import 'package:evently/features/auth/sign_up_view.dart' show SignUpView;
import 'package:evently/features/edit_event/presenter/screens/edit_event_screen.dart';
import 'package:evently/features/event_details/presenter/screens/event_details_screen.dart';
import 'package:evently/features/layout/layout_view.dart';
import 'package:evently/features/onboarding/presenter/screens/on_boarding_screen.dart';
import 'package:evently/features/onboarding/presenter/screens/welcome_screen.dart';
import 'package:evently/features/splash/presenter/splash_screen.dart';

import 'package:flutter/material.dart';

Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.initRoute:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => SplashScreen(),
      );
    case AppRoutes.onBoardingRoute:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => OnBoardingScreen(),
      );
    case AppRoutes.welcomeScreenRoute:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => WelcomeScreen(),
      );
    case AppRoutes.layoutRoute:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => LayoutView(),
      );
    case AppRoutes.signInRoute:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => SignInView(),
      );
    case AppRoutes.signUpRoute:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => SignUpView(),
      );
    case AppRoutes.forgetPassRoute:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => ForgotPassword(),
      );
    case AppRoutes.addEvent:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => AddEventScreen(),
      );
    case AppRoutes.eventDetails:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => EventDetailsScreen(),
      );
    case AppRoutes.editEvent:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => EditEventScreen(),
      );
    default:
      return MaterialPageRoute(
        settings: settings,
        builder: (_) => SplashScreen(),
      );
  }
}
