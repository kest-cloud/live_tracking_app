import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:live_tracking_app/presentation/view/live_tracking_shell_view.dart';

final appRouterProvider = Provider<GoRouter>(
  (ref) => GoRouter(
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        name: 'live-tracking',
        builder: (context, state) => const LiveTrackingShellView(),
      ),
    ],
  ),
);
