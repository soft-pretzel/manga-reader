import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/providers/providers.dart';

class LibraryPage extends ConsumerWidget {
  LibraryPage({super.key});

  final _menuController = MenuController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final servers = ref.watch(watchAllServersProvider);
    return Column(
      children: [
        AppBar(
          actions: [
            MenuAnchor(
              controller: _menuController,
              menuChildren: [
                MenuItemButton(
                  onPressed: () {
                    ref.watch(
                      addServerProvider(
                        name: 'Test',
                        type: .kavita,
                        url: 'https://example.com',
                      ),
                    );
                  },
                  child: Text('Add server'),
                ),
              ],
              child: IconButton(
                onPressed: _menuController.open,
                icon: const Icon(Icons.more_vert_rounded),
              ),
            ),
          ],
          title: const Text('Library'),
        ),
        Expanded(
          child: switch (servers) {
            AsyncValue(:final value?) => ListView.builder(
              itemBuilder: (context, index) {
                final server = value[index];
                return ListTile(
                  title: Text(server.name),
                  trailing: IconButton(
                    onPressed: () {
                      ref.watch(deleteServerProvider(server.id!));
                    },
                    icon: const Icon(Icons.close_rounded),
                  ),
                );
              },
              itemCount: value.length,
            ),
            AsyncValue(error: != null) => Center(
              child: Text('Error: ${servers.error}'),
            ),
            AsyncValue() => const Center(child: CircularProgressIndicator()),
          },
        ),
      ],
    );
  }
}
