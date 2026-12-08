import 'dart:io';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../domain/entities/folder/folder.dart';

class FolderListTile extends ConsumerWidget {
  final Folder folder;

  const new({super.key, required this.folder});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      onTap: () {
        context.pushNamed(
          RouteNames.folder,
          pathParameters: {'folderId': '${folder.id}'},
        );
      },
      leading: FutureBuilder(
        future: folder.covers,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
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
                      child: snapshot.data!.elementAtOrNull(2) != null
                          ? Image.file(File(snapshot.data![2]))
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
                      child: snapshot.data!.elementAtOrNull(1) != null
                          ? Image.file(File(snapshot.data![1]))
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
                  child: snapshot.data!.elementAtOrNull(0) != null
                      ? Image.file(File(snapshot.data![0]))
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
      trailing: Text(
        'Folder',
        style: TextTheme.of(context).bodyMedium!
            .apply(color: ColorScheme.of(context).outline),
      ),
    );
  }
}
