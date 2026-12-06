import 'dart:async';

import '../../entities/library_item/library_item.dart';
import '../../repositories/folder_repository.dart';
import '../../repositories/server_repository.dart';

class WatchAllLibraryItems {
  final FolderRepository folderRepository;
  final ServerRepository serverRepository;

  const WatchAllLibraryItems({
    required this.folderRepository,
    required this.serverRepository,
  });

  Stream<List<LibraryItem>> call() {
    final controller = StreamController<List<LibraryItem>>();
    final folders = folderRepository.watchAllFolders();
    final servers = serverRepository.watchAllServers();
    folders.listen((folders) {
      servers.listen((servers) {
        final items = [...folders, ...servers];
        items.sort((a, b) => a.getDateAdded().compareTo(b.getDateAdded()));
        controller.sink.add(items);
      });
    });
    return controller.stream;
  }
}
