import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/server/server.dart';
import '../providers/server/server_providers.dart';

class ServerListTile extends ConsumerWidget {
  final Server server;

  const new({super.key, required this.server});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      title: Text(server.name),
      trailing: IconButton(
        onPressed: () => ref.read(deleteServerProvider(server.id!)),
        icon: const Icon(Icons.close_rounded),
      ),
    );
  }
}
