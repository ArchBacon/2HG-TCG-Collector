// Copyright 2026 Christian Delicaat. All rights reserved.

import 'package:app/domain/models/collection/list_kind.dart';
import 'package:app/ui/card/widgets/card_screen_container.dart';
import 'package:app/ui/cart/widgets/cart_screen_container.dart';
import 'package:app/ui/catalog/widgets/catalog_screen_container.dart';
import 'package:app/ui/collection/widgets/collection_screen_container.dart';
import 'package:app/ui/notifications/widgets/notifications_screen.dart';
import 'package:app/ui/privacy/widgets/privacy_screen.dart';
import 'package:app/ui/scan/widgets/scan_screen.dart';
import 'package:app/ui/settings/widgets/settings_screen.dart';
import 'package:app/ui/shared/app_state.dart';
import 'package:app/ui/shell/app_shell.dart';
import 'package:app/ui/start/widgets/start_screen_container.dart';
import 'package:go_router/go_router.dart';

import 'routes.dart';

/// Top go_router entry point. Call after AppPreferences.load: where the app opens depends on the
/// saved settings.
GoRouter router() => GoRouter(
  // The start screen, or straight into the last game when that's switched on
  initialLocation: openLastGameOnStart.value ? Routes.gameHome : Routes.start,
  debugLogDiagnostics: true,
  routes: [
    GoRoute(path: Routes.start, builder: (context, state) => const StartScreenContainer()),
    // Bottom navigation tabs, for the selected game. Branch order must match the items in AppShell.
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(path: Routes.catalog, builder: (context, state) => const CatalogScreenContainer())],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.collection,
              builder: (context, state) => const CollectionsScreenContainer(kind: ListKind.collection),
              // A collection, over the tab (keeping the nav bar)
              routes: [
                GoRoute(
                  path: ':id',
                  builder: (context, state) =>
                      CollectionScreenContainer(kind: ListKind.collection, collectionId: state.pathParameters['id']!),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.wishlist,
              builder: (context, state) => const CollectionsScreenContainer(kind: ListKind.wishlist),
              // A wishlist, over the tab (keeping the nav bar)
              routes: [
                GoRoute(
                  path: ':id',
                  builder: (context, state) =>
                      CollectionScreenContainer(kind: ListKind.wishlist, collectionId: state.pathParameters['id']!),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.settings,
              builder: (context, state) => const SettingsScreen(),
              // The received notifications and the privacy policy, over the tab (keeping the nav bar)
              routes: [
                GoRoute(path: Routes.notificationsPath, builder: (context, state) => const NotificationsScreenContainer()),
                GoRoute(path: Routes.privacyPath, builder: (context, state) => const PrivacyScreen()),
              ],
            ),
          ],
        ),
      ],
    ),
    // Outside the shell, so they cover the nav bar. The cart opens from the cart button in the
    // header; card details from any card; settings from the start screen.
    GoRoute(path: Routes.cart, builder: (context, state) => const CartScreenContainer()),
    GoRoute(path: Routes.card, builder: (context, state) => CardScreenContainer(cardId: state.pathParameters['id']!)),
    GoRoute(path: Routes.scan, builder: (context, state) => const ScanScreen()),
    GoRoute(
      path: Routes.appSettings,
      builder: (context, state) => const SettingsScreen(),
      routes: [
        GoRoute(path: Routes.notificationsPath, builder: (context, state) => const NotificationsScreenContainer()),
        GoRoute(path: Routes.privacyPath, builder: (context, state) => const PrivacyScreen()),
      ],
    ),
  ],
);
