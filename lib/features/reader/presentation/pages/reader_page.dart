import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../providers/book_provider.dart';

class ReaderPage extends ConsumerStatefulWidget {
  final int bookId;

  const ReaderPage({super.key, required this.bookId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ReaderPageState();
}

class _ReaderPageState extends ConsumerState<ReaderPage> {
  PageController? _pageController;

  @override
  void dispose() {
    _pageController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bookProvider = ref.watch(getBookProvider(widget.bookId));
    return bookProvider.when(
      data: (book) {
        _pageController ??= PageController(initialPage: book.currentPage - 1);
        final pagesProvider = ref.watch(getPagesProvider(book));
        return pagesProvider.when(
          data: (pages) {
            return PageView.builder(
              controller: _pageController,
              itemBuilder: (context, index) {
                final page = pages[index];
                if (page != null) {
                  return Image.memory(page);
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
              itemCount: pages.length,
              onPageChanged: (value) {
                ref.read(setCurrentPageProvider(book.id, value + 1));
                if (value == 0) {
                  ref.read(setReadingStatusProvider(book.id, .unread));
                } else if (value > (book.pageCount - 4)) {
                  ref.read(setReadingStatusProvider(book.id, .finished));
                } else if (book.status != .inProgress) {
                  ref.read(setReadingStatusProvider(book.id, .inProgress));
                }
              },
            );
          },
          error: (error, _) {
            return Center(child: Text('$error'));
          },
          loading: () {
            return const Center(child: CircularProgressIndicator());
          },
        );
      },
      error: (error, _) {
        return Center(child: Text('$error'));
      },
      loading: () {
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
