import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/server/server.dart';
import 'library_list_tile.dart';

class ServerListTile extends ConsumerWidget {
  final Server server;

  const new({super.key, required this.server});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return LibraryListTile(
      title: Text(server.name),
      subtitle: Text(switch (server.type) {
        .kavita => 'Kavita',
        .opds => 'OPDS',
        .stump => 'Stump',
      }),
      trailing: const Icon(Icons.keyboard_arrow_right_rounded),
    );
  }
}
