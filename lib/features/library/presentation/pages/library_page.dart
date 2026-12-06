import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/folder/folder.dart';
import '../../domain/entities/server/server.dart';
import '../providers/folder/folder_providers.dart';
import '../providers/library_item/library_item_providers.dart';
import '../providers/server/server_providers.dart';
import '../widgets/folder_list_tile.dart';
import '../widgets/server_list_tile.dart';

class LibraryPage extends ConsumerWidget {
  LibraryPage({super.key});

  final _menuController = MenuController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stream = ref.watch(watchAllLibraryItemsProvider);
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
                      name: 'Server',
                      type: .kavita,
                      url: 'https://example.com',
                    ),
                  ),
                  child: const Text('Add server'),
                ),
                MenuItemButton(
                  onPressed: () => ref.read(addFolderProvider),
                  child: const Text('Add folder'),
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
          child: stream.when(
            data: (items) {
              if (items.isEmpty) {
                return const Center(child: Text('Library is empty'));
              }
              return ListView.builder(
                itemBuilder: (context, index) {
                  final item = items[index];
                  switch (items[index].runtimeType) {
                    case Folder:
                      return FolderListTile(folder: item as Folder);
                    case Server:
                      return ServerListTile(server: item as Server);
                    default:
                      return null;
                  }
                },
                itemCount: items.length,
              );
            },
            error: (error, _) => Center(child: Text('Error: $error')),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
        ),
      ],
    );
  }
}
