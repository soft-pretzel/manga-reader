import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/book/book.dart';
import '../providers/book/book_providers.dart';
import 'library_list_tile.dart';

class BookListTile extends ConsumerWidget {
  final Book book;

  const new({super.key, required this.book});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cover = ref.watch(bookCoverProvider(book));
    return LibraryListTile(
      leading: cover.when(
        data: (data) {
          return Center(
            child: Card(
              clipBehavior: .antiAlias,
              margin: const .all(0),
              shape: const RoundedRectangleBorder(
                borderRadius: .all(.circular(2)),
              ),
              child: Image.file(File(data)),
            ),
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
        MenuItemButton(
          child: Text(
            book.status == .unread ? 'Mark as finished' : 'Mark as unread',
          ),
        ),
      ],
      title: Text(book.title),
      trailing: Text(
        switch (book.status) {
          .unread => 'In progress',
          .inProgress => 'In progress',
          .finished => 'Finished',
        },
        style: TextTheme.of(context).bodyMedium!
            .apply(color: ColorScheme.of(context).outline),
      ),
    );
  }
}
