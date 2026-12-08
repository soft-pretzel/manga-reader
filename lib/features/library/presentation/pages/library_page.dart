import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/book/book.dart';
import '../../domain/entities/folder/folder.dart';
import '../../domain/entities/server/server.dart';
import '../providers/folder/folder_providers.dart';
import '../providers/library_item/library_item_providers.dart';
import '../providers/server/server_providers.dart';
import '../widgets/book_list_tile.dart';
import '../widgets/folder_list_tile.dart';
import '../widgets/server_list_tile.dart';

class LibraryPage extends ConsumerWidget {
  final int? folderId;

  LibraryPage({super.key, this.folderId});

  final _menuController = MenuController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stream = ref.watch(watchLibraryItemsProvider(folderId));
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
                  onPressed: () async {
                    final folder = await ref.read(addFolderProvider.future);
                    if (folder != null) {
                      ref.read(parseFolderProvider(folder));
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Added folder \'${folder.name}\''),
                          ),
                        );
                      }
                    } else {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'No folder selected or folder already exists',
                            ),
                          ),
                        );
                      }
                    }
                  },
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
              return Material(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    final item = items[index];
                    switch (item.runtimeType) {
                      case Book:
                        return BookListTile(book: item as Book);
                      case Folder:
                        return FolderListTile(folder: item as Folder);
                      case Server:
                        return ServerListTile(server: item as Server);
                      default:
                        return null;
                    }
                  },
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const Divider(height: 0),
                ),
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
