import 'package:material_ui/material_ui.dart';
import 'package:signals/signals_flutter.dart';

import 'library_view_model.dart';

class LibraryView extends StatelessWidget {
  final LibraryViewModel viewModel;

  LibraryView({super.key, required this.viewModel});

  final _menuController = MenuController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          actions: [
            MenuAnchor(
              controller: _menuController,
              menuChildren: [
                MenuItemButton(
                  onPressed: () => viewModel.addServer(),
                  child: Text('Add server'),
                ),
              ],
              child: IconButton(
                onPressed: _menuController.open,
                icon: const Icon(Icons.more_vert),
              ),
            ),
          ],
          title: Text('Library'),
        ),
        SignalBuilder(
          builder: (context) {
            if (viewModel.servers.isEmpty) {
              return const Center(child: Text('Library is empty'));
            }
            return Expanded(
              child: ListView.builder(
                itemBuilder: (context, index) {
                  final server = viewModel.servers[index];
                  return ListTile(title: Text(server.name));
                },
                itemCount: viewModel.servers.length,
              ),
            );
          },
        ),
      ],
    );
  }
}
