import 'package:material_ui/material_ui.dart';
import 'package:signals/signals_flutter.dart';

import '../../../data/models/server/server.dart';
import 'library_view_model.dart';

class LibraryView extends SignalWidget {
  final LibraryViewModel viewModel;

  LibraryView({super.key, required this.viewModel});

  final _menuController = MenuController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          title: Text('Library'),
          actions: [
            MenuAnchor(
              controller: _menuController,
              menuChildren: [
                MenuItemButton(
                  onPressed: () {},
                  child: const Text('Add library'),
                ),
              ],
              child: IconButton(
                onPressed: _menuController.open,
                icon: const Icon(Icons.more_vert),
              ),
            ),
          ],
        ),
        if (viewModel.items != null)
          viewModel.items!.value.map(
            data: (items) {
              for (final item in items) {
                switch (item.runtimeType) {
                  case Server:
                    item as Server;
                    return Center(child: Text(item.name));
                }
              }
              return const Center(child: Text('Library is empty'));
            },
            error: () {
              return const Center(child: Text('Error loading Library'));
            },
            loading: () {
              return const Center(child: CircularProgressIndicator());
            },
          ),
      ],
    );
  }
}
