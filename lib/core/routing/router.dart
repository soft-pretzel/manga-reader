import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/home/presentation/pages/home_page.dart';
import '../../features/library/presentation/pages/library_page.dart';
import '../../features/library/presentation/pages/library_page_new.dart';
import '../../features/reader/presentation/pages/reader_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import 'routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _libraryNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'library');
final _settingsNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'settings');

final router = GoRouter(
  initialLocation: RoutePaths.home,
  navigatorKey: _rootNavigatorKey,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return Scaffold(
          body: navigationShell,
          bottomNavigationBar: NavigationBar(
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.menu_book_rounded),
                label: 'Library',
              ),
              NavigationDestination(
                icon: Icon(Icons.settings_rounded),
                label: 'Settings',
              ),
            ],
            maintainBottomViewPadding: true,
            onDestinationSelected: (index) => navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            ),

            selectedIndex: navigationShell.currentIndex,
          ),
        );
      },
      branches: [
        StatefulShellBranch(
          navigatorKey: _homeNavigatorKey,
          routes: [
            GoRoute(
              path: RoutePaths.home,
              builder: (context, state) {
                return const HomePage();
              },
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _libraryNavigatorKey,
          routes: [
            GoRoute(
              name: RouteNames.library,
              path: RoutePaths.library,
              builder: (context, state) {
                return const LibraryPageNew();
              },
              routes: [
                GoRoute(
                  name: RouteNames.folder,
                  path: RoutePaths.folder,
                  builder: (context, state) {
                    return LibraryPageNew(
                      folderId: int.parse(state.pathParameters['folderId']!),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _settingsNavigatorKey,
          routes: [
            GoRoute(
              path: RoutePaths.settings,
              builder: (context, state) {
                return const SettingsPage();
              },
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      name: RouteNames.reader,
      path: RoutePaths.reader,
      builder: (context, state) {
        return ReaderPage(bookId: int.parse(state.pathParameters['bookId']!));
      },
    ),
  ],
);
