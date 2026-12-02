import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:momentum/data/repositories/auth/auth_repository.dart';
import 'package:momentum/data/repositories/example/example_repository.dart';
import 'package:momentum/data/repositories/social/social_repository.dart';
import 'package:momentum/data/repositories/task/task_repository.dart';
import 'package:momentum/ui/auth/view_models/auth_viewmodel.dart';
import 'package:momentum/ui/auth/widgets/login_screen.dart';
import 'package:momentum/ui/example/example_screen.dart';
import 'package:momentum/ui/example/example_view_model.dart';
import 'package:momentum/ui/calendar/widgets/calendar_screen.dart';
import 'package:momentum/ui/calendar/view_models/calendar_viewmodel.dart';
import 'package:momentum/ui/settings/widgets/settings_screen.dart';
import 'package:momentum/ui/settings/view_models/settings_viewmodel.dart';
import 'package:momentum/ui/social/view_models/group_create_viewmodel.dart';
import 'package:momentum/ui/social/view_models/group_join_viewmodel.dart';
import 'package:momentum/ui/social/widgets/group_join_screen.dart';
import 'package:momentum/ui/statistics/view_models/statistics_viewmodel.dart';
import 'package:momentum/ui/home/widgets/home_screen.dart';
import 'package:momentum/ui/social/widgets/social_screen.dart';
import 'package:momentum/ui/home/view_models/home_viewmodel.dart';
import 'package:momentum/ui/social/view_models/social_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:momentum/ui/core/widgets/main_scaffold.dart';
import '../ui/social/widgets/group_create_screen.dart';
import 'routes.dart';
import 'package:momentum/data/repositories/statistics/statistics_repository.dart';
import 'package:momentum/ui/statistics/widgets/statistics_screen.dart';

GoRouter router(AuthRepository authRepository) => GoRouter(
  initialLocation: Routes.home,
  redirect: _redirect,
  refreshListenable: authRepository,
  routes: [
    GoRoute(
      path: Routes.login,
      builder: (context, state) =>
          LoginScreen(viewModel: AuthViewModel(context.read<AuthRepository>())),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScaffold(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.calendar,
              builder: (context, state) => CalendarScreen(
                viewModel: CalendarViewModel(
                  taskRepository: context.read<TaskRepository>(),
                ),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.social,
              builder: (context, state) => SocialScreen(
                viewModel: SocialViewModel(
                  socialRepository: context.read<SocialRepository>(),
                  authRepository: context.read<AuthRepository>(),
                  taskRepository: context.read<TaskRepository>(),
                ),
              ),
              routes: [
                GoRoute(
                  path: Routes.groupJoinRelative,
                  builder: (context, state) => GroupJoinScreen(
                    viewModel: GroupJoinViewModel(
                      socialRepository: context.read<SocialRepository>(),
                    ),
                  ),
                ),
                GoRoute(
                  path: Routes.groupCreateRelative,
                  builder: (context, state) => GroupCreateScreen(
                    viewModel: GroupCreateViewModel(
                      socialRepository: context.read<SocialRepository>(),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.home,
              builder: (context, state) => HomeScreen(
                viewModel: HomeViewModel(
                  taskRepository: context.read<TaskRepository>(),
                ),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.statistics,
              builder: (context, state) => StatisticsScreen(
                viewModel: StatisticsViewModel(
                  statisticsRepository: context.read<StatisticsRepository>(),
                  taskRepository: context.read<TaskRepository>(),
                ),
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.settings,
              builder: (context, state) => SettingsScreen(
                viewModel: SettingsViewModel(
                  authRepository: context.read<AuthRepository>(),
                  socialRepository: context.read<SocialRepository>(),
                ),
              ),
            ),
          ],
        ),
        // Doesn't need to be here necessarily, but doesn't hurt since
        // we don't use it in the navbar anyways.
        // Can be used for testing purposes maybe?
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.example,
              builder: (context, state) => ExampleScreen(
                viewModel: ExampleViewModel(
                  exampleRepository: context.read<ExampleRepository>(),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);

Future<String?> _redirect(BuildContext context, GoRouterState state) async {
  final loggedIn = context.read<AuthRepository>().isAuthorized;
  final loggingIn = state.matchedLocation == Routes.login;
  if (!loggedIn) {
    return Routes.login;
  }

  if (loggingIn) {
    return Routes.home;
  }

  return null;
}
