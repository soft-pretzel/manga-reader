import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/di/injection.dart';
import '../../../../shared/domain/entities/book.dart';
import '../../domain/entities/folder.dart';
import '../../domain/entities/server.dart';
import '../bloc/library_bloc.dart';
import '../widgets/book_list_tile.dart';
import '../widgets/folder_list_tile.dart';
import '../widgets/server_list_tile.dart';

class LibraryPageNew extends StatelessWidget {
  final int? folderId;

  const new({super.key, this.folderId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LibraryBloc>()..add(LibraryEvent.started(folderId)),
      child: Column(
        children: [
          AppBar(title: const Text('Library')),
          Expanded(
            child: BlocBuilder<LibraryBloc, LibraryState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const SizedBox(),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  success: (items) {
                    return ListView.separated(
                      itemBuilder: (context, index) {
                        final item = items[index];
                        switch (item) {
                          case Book():
                            return BookListTile(book: item);
                          case Folder():
                            return FolderListTile(folder: item);
                          case Server():
                            return ServerListTile(server: item);
                          default:
                            return null;
                        }
                      },
                      itemCount: items.length,
                      padding: const .all(0),
                      separatorBuilder: (_, _) => const Divider(height: 0),
                    );
                  },
                  failure: (error) => Center(child: Text('$error')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
