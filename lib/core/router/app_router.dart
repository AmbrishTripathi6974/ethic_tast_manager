import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/di/injection.dart';
import 'package:task_manager/core/router/auth_refresh.dart';
import 'package:task_manager/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:task_manager/features/auth/presentation/screens/login_screen.dart';
import 'package:task_manager/features/auth/presentation/screens/register_screen.dart';
import 'package:task_manager/features/auth/presentation/screens/splash_screen.dart';
import 'package:task_manager/features/tasks/presentation/bloc/task_bloc.dart';
import 'package:task_manager/features/tasks/presentation/screens/add_edit_task_screen.dart';
import 'package:task_manager/features/tasks/presentation/screens/task_details_screen.dart';
import 'package:task_manager/features/tasks/presentation/screens/task_list_screen.dart';

GoRouter createRouter(AuthBloc authBloc) {
  return GoRouter(
    initialLocation: '/',
    refreshListenable: AuthRefresh(authBloc),
    redirect: (context, state) {
      final location = state.matchedLocation;
      final authState = authBloc.state;
      final isAuthRoute = location == '/login' || location == '/register';
      final isSplash = location == '/';

      return authState.when(
        unknown: () => isSplash ? null : '/',
        loading: () => null,
        authenticated: (_) {
          if (isSplash || isAuthRoute) {
            return '/tasks';
          }
          return null;
        },
        unauthenticated: (_) => isAuthRoute ? null : '/login',
      );
    },
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (_) {
              final auth = context.read<AuthBloc>().state;
              final userId = auth.maybeWhen(
                authenticated: (user) => user.id,
                orElse: () => '',
              );
              return sl<TaskBloc>()
                ..add(TaskEvent.loadRequested(userId: userId));
            },
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/tasks',
            builder: (context, state) => const TaskListScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const AddEditTaskScreen(),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) {
                  return TaskDetailsScreen(taskId: state.pathParameters['id']!);
                },
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) {
                      return AddEditTaskScreen(
                        taskId: state.pathParameters['id'],
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
