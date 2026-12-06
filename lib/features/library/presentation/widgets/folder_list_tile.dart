import 'dart:io';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/folder/folder.dart';
import '../providers/folder/folder_providers.dart';

class FolderListTile extends ConsumerWidget {
  final Folder folder;

  const new({super.key, required this.folder});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      leading: FutureBuilder(
        future: folder.covers,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return Stack(
              children: [
                Transform.rotate(
                  angle: (pi / 180) * -4,
                  child: Card(
                    color: ColorScheme.of(context).surfaceContainer,
                    margin: const .all(0),
                    child: Image.file(File(snapshot.data![2])),
                  ),
                ),
                Transform.rotate(
                  angle: (pi / 180) * 4,
                  child: Card(
                    color: ColorScheme.of(context).surfaceContainerHigh,
                    margin: const .all(0),
                    child: Image.file(File(snapshot.data![1])),
                  ),
                ),
                Card(
                  margin: const .all(0),
                  child: Image.file(File(snapshot.data![0])),
                ),
              ],
            );
          } else if (snapshot.hasError) {
            return Text('${snapshot.error}');
          } else {
            return const CircularProgressIndicator();
          }
        },
      ),
      subtitle: FutureBuilder(
        future: folder.itemCount,
        builder: (_, snapshot) {
          if (snapshot.hasData) {
            return Text(
              snapshot.data == 1
                  ? '${snapshot.data} item'
                  : '${snapshot.data} items',
            );
          } else if (snapshot.hasError) {
            return Text('${snapshot.error}');
          } else {
            return const Text('Loading...');
          }
        },
      ),
      title: Text(folder.name),
      trailing: IconButton(
        onPressed: () => ref.read(deleteFolderProvider(folder.id!)),
        icon: const Icon(Icons.close_rounded),
      ),
    );
  }
}
