
import 'package:blog_post_app/features/presentation/screens/auth/sign_in_screen.dart';
import 'package:blog_post_app/features/presentation/screens/auth/sign_up_screen.dart';
import 'package:blog_post_app/features/presentation/screens/home/blog_details_screen.dart';
import 'package:blog_post_app/features/presentation/screens/home/bookmarks_screen.dart';
import 'package:blog_post_app/features/presentation/screens/home/home_screen.dart';
import 'package:blog_post_app/features/presentation/screens/onBoarding_screen.dart';
import 'package:blog_post_app/features/presentation/screens/user/update_password_screen.dart';
import 'package:blog_post_app/features/presentation/screens/user/update_profile_screen.dart';
import 'package:blog_post_app/features/presentation/screens/user/user_profile_screen.dart';
import 'package:flutter/widgets.dart';

import 'route_helper.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
   routes: [
    GoRoute(
      path: RouteHelper.onboarding,
      builder: (context, state) => const OnboardingScreen(),
       ),

       GoRoute(
        path: RouteHelper.signin,
        builder: (context, state) => const SignInScreen(),
        routes: [
          GoRoute(
            path: 'signup',
            builder: (context, state) => const SignUpScreen(),
          )
        ]
       ),

       GoRoute(
        path: RouteHelper.blog,
        builder: (context, state) => const BlogDetailsScreen(),

       ),

       StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => HomeScreen(
          navigationShell : navigationShell 
        ),
        branches: [
          StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouteHelper.bookmark,
              builder: (context, state) => const BookmarksScreen(),
            ),
          ],
        ),

        StatefulShellBranch(routes: [
          GoRoute(path: RouteHelper.user ,
          builder: (context, state) => const UserProfileScreen(),
          routes: [
            GoRoute(
              path: 'settings',
              builder: (context, state) => const UpdateProfileScreen(),
            ),
            GoRoute(
              path: 'update-password',
              builder: (context, state) => const UpdatePasswordScreen(),
            )
          ]
          )
        ]),



        ]      
)
]
);