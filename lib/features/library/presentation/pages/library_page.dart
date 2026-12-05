import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../providers/server_providers.dart';

class LibraryPage extends ConsumerWidget {
  LibraryPage({super.key});

  final _menuController = MenuController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final serverStream = ref.watch(watchAllServersProvider);
    return Column(
      children: [
        AppBar(
          actions: [
            MenuAnchor(
              controller: _menuController,
              menuChildren: [
                MenuItemButton(
                  onPressed: () => ref.read(
                    addServerProvider(
                      name: 'Test',
                      type: .kavita,
                      url: 'https://example.com',
                    ),
                  ),
                  child: const Text('Add server'),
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
          child: serverStream.when(
            data: (servers) => ListView.builder(
              itemBuilder: (context, index) {
                final server = servers[index];
                return ListTile(
                  title: Text(server.name),
                  trailing: IconButton(
                    onPressed: () => ref.read(deleteServerProvider(server.id!)),
                    icon: const Icon(Icons.close_rounded),
                  ),
                );
              },
              itemCount: servers.length,
            ),
            error: (error, _) => Center(child: Text('Error: $error')),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
        ),
      ],
    );
  }
}
