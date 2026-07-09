import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../ui/screens/add_edit_vehicle/add_edit_vehicle_screen.dart';
import '../../ui/screens/barcode_scanner/barcode_scanner_screen.dart';
import '../../ui/screens/collection/collection_screen.dart';
import '../../ui/screens/dashboard/dashboard_screen.dart';
import '../../ui/screens/settings/settings_screen.dart';
import '../../ui/screens/vehicle_detail/vehicle_detail_screen.dart';
import '../../ui/widgets/app_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/dashboard',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/dashboard',
              builder: (context, state) => const DashboardScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/collection',
              builder: (context, state) => const CollectionScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/settings',
              builder: (context, state) => const SettingsScreen(),
            ),
          ]),
        ],
      ),
      GoRoute(
        path: '/vehicle/add',
        builder: (context, state) {
          final prefillBarcode = state.uri.queryParameters['barcode'];
          return AddEditVehicleScreen(prefillBarcode: prefillBarcode);
        },
      ),
      GoRoute(
        path: '/vehicle/:id',
        builder: (context, state) =>
            VehicleDetailScreen(vehicleId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/vehicle/:id/edit',
        builder: (context, state) =>
            AddEditVehicleScreen(vehicleId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/scanner',
        builder: (context, state) => const BarcodeScannerScreen(),
      ),
    ],
  );
});
