import 'dart:io';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../domain/entities/folder/folder.dart';
import '../providers/folder/folder_providers.dart';
import 'library_list_tile.dart';

class FolderListTile extends ConsumerWidget {
  final Folder folder;

  const new({super.key, required this.folder});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final covers = ref.watch(folderCoversProvider(folder.id!));
    return LibraryListTile(
      onTap: () {
        context.pushNamed(
          RouteNames.folder,
          pathParameters: {'folderId': '${folder.id}'},
        );
      },
      leading: covers.when(
        data: (data) {
          return Stack(
            children: [
              Positioned.fill(
                child: Transform.rotate(
                  angle: (pi / 180) * -4,
                  child: Card(
                    clipBehavior: .antiAlias,
                    color: ColorScheme.of(context).surfaceContainer,
                    margin: const .symmetric(vertical: 4),
                    shape: const RoundedRectangleBorder(
                      borderRadius: .all(.circular(2)),
                    ),
                    child: data.elementAtOrNull(2) != null
                        ? data[2] != null
                              ? Image.file(File(data[2]!))
                              : const CircularProgressIndicator()
                        : const SizedBox(),
                  ),
                ),
              ),
              Positioned.fill(
                child: Transform.rotate(
                  angle: (pi / 180) * 4,
                  child: Card(
                    clipBehavior: .antiAlias,
                    color: ColorScheme.of(context).surfaceContainerHigh,
                    margin: const .symmetric(vertical: 4),
                    shape: const RoundedRectangleBorder(
                      borderRadius: .all(.circular(2)),
                    ),
                    child: data.elementAtOrNull(1) != null
                        ? data[1] != null
                              ? Image.file(File(data[1]!))
                              : const CircularProgressIndicator()
                        : const SizedBox(),
                  ),
                ),
              ),
              Card(
                clipBehavior: .antiAlias,
                margin: const .symmetric(vertical: 4),
                shape: const RoundedRectangleBorder(
                  borderRadius: .all(.circular(2)),
                ),
                child: data.elementAtOrNull(0) != null
                    ? data[0] != null
                          ? Image.file(File(data[0]!))
                          : const CircularProgressIndicator()
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          return SizedBox.square(
                            dimension: constraints.maxHeight,
                          );
                        },
                      ),
              ),
            ],
          );
        },
        error: (error, _) {
          return Text('$error');
        },
        loading: () {
          return const CircularProgressIndicator();
        },
      ),
      menuChildren: [
        const MenuItemButton(child: Text('Select')),
        MenuItemButton(
          onPressed: () => ref.read(deleteFolderProvider(folder.id!)),
          child: const Text('Delete'),
        ),
      ],
      subtitle: Text(
        folder.itemCount == 1
            ? '${folder.itemCount} item'
            : '${folder.itemCount} items',
      ),
      title: Text(folder.name),
      trailing: const Icon(Icons.keyboard_arrow_right_rounded),
    );
  }
}
