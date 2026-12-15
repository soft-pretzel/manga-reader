import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../shared/domain/entities/book.dart';
import 'library_list_tile.dart';

class BookListTile extends ConsumerWidget {
  final Book book;

  const new({super.key, required this.book});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return LibraryListTile(
      leading: Center(
        child: book.cover != null
            ? Card(
                clipBehavior: .antiAlias,
                margin: const .all(0),
                shape: const RoundedRectangleBorder(
                  borderRadius: .all(.circular(2)),
                ),
                child: Image.file(File(book.cover!)),
              )
            : const CircularProgressIndicator(),
      ),
      menuChildren: [
        MenuItemButton(
          child: Text(
            book.status == .unread ? 'Mark as finished' : 'Mark as unread',
          ),
        ),
      ],
      onTap: () {
        context.pushNamed(
          RouteNames.reader,
          pathParameters: {'bookId': '${book.id}'},
        );
      },
      subtitle: Text(
        book.pageCount == 1
            ? '${book.pageCount} page'
            : '${book.pageCount} pages',
      ),
      title: Text(book.title),
      trailing: Text(
        book.status.label,
        style: TextTheme.of(context).bodyMedium!
            .apply(color: ColorScheme.of(context).outline),
      ),
    );
  }
}
