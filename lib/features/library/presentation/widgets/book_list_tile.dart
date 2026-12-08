import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/book/book.dart';
import '../providers/book/book_providers.dart';

class BookListTile extends ConsumerWidget {
  final Book book;

  const new({super.key, required this.book});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cover = ref.watch(bookCoverProvider(book));
    return ListTile(
      leading: cover.when(
        data: (data) {
          return Card(
            clipBehavior: .antiAlias,
            margin: const .symmetric(vertical: 4),
            shape: const RoundedRectangleBorder(
              borderRadius: .all(.circular(2)),
            ),
            child: Image.file(File(book.cover!)),
          );
        },
        error: (error, stackTrace) {
          return Text('$error');
        },
        loading: () {
          return const CircularProgressIndicator();
        },
      ),
      title: Text(book.title),
      trailing: Text(
        'Book',
        style: TextTheme.of(context).bodyMedium!
            .apply(color: ColorScheme.of(context).outline),
      ),
    );
  }
}
