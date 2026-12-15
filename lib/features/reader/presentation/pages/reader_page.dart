import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vector_math/vector_math_64.dart';

import '../../../../shared/domain/entities/book.dart';
import '../providers/book_provider.dart';

class ReaderPage extends ConsumerStatefulWidget {
  final int bookId;

  const ReaderPage({super.key, required this.bookId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ReaderPageState();
}

class _ReaderPageState extends ConsumerState<ReaderPage>
    with SingleTickerProviderStateMixin {
  Animation? _animation;
  late final AnimationController _animationController;
  Book? _book;
  final _pageController = PageController();
  final _transformationController = TransformationController();
  bool _updateCurrentPage = false;

  void _onDoubleTapDown(TapDownDetails details) {
    if (_transformationController.value != .identity()) {
      _animation =
          Matrix4Tween(
            begin: _transformationController.value,
            end: .identity(),
          ).animate(
            CurveTween(curve: Curves.easeOut).animate(_animationController),
          );
    } else {
      _animation =
          Matrix4Tween(
            begin: .identity(),
            end: .identity()
              ..translateByVector2(
                Vector2(-details.globalPosition.dx, -details.globalPosition.dy),
              )
              ..scaleByVector3(Vector3.all(2)),
          ).animate(
            CurveTween(curve: Curves.easeOut).animate(_animationController),
          );
    }
    _animationController.forward(from: 0);
  }

  void _onPageChanged(int value, Orientation orientation) {
    if (_updateCurrentPage) {
      if (orientation == .landscape) {
        value = value * 2;
        if (value == 0) value++;
      } else {
        value++;
      }
      ref.read(setCurrentPageProvider(_book!.id, value));
    }
  }

  Widget _page(Uint8List? image) {
    if (image == null) {
      return const Center(child: CircularProgressIndicator());
    } else {
      return Image.memory(image);
    }
  }

  @override
  void initState() {
    _animationController =
        AnimationController(
          duration: const Duration(milliseconds: 500),
          vsync: this,
        )..addListener(
          () => _transformationController.value =
              _animation?.value ?? .identity(),
        );
    SystemChrome.setEnabledSystemUIMode(.immersiveSticky);
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _transformationController.dispose();
    SystemChrome.setEnabledSystemUIMode(.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ref
        .watch(bookProvider(widget.bookId))
        .when(
          data: (book) {
            _book ??= book;
            return ref
                .watch(pagesProvider(book))
                .when(
                  data: (pages) {
                    return OrientationBuilder(
                      builder: (context, orientation) {
                        _updateCurrentPage = false;
                        if (orientation == .portrait) {
                          _pageController.jumpToPage(book.currentPage - 1);
                        } else {
                          _pageController.jumpToPage(
                            ((book.currentPage - 1) / 2).round(),
                          );
                        }
                        _updateCurrentPage = true;
                        return Stack(
                          children: [
                            InteractiveViewer(
                              transformationController:
                                  _transformationController,
                              child: PageView.builder(
                                controller: _pageController,
                                itemBuilder: (context, index) {
                                  if (index == 0) return _page(pages[index]);
                                  if (orientation == .landscape) {
                                    index = index * 2;
                                    if (index == book.pageCount &&
                                        book.pageCount % 2 == 0) {
                                      return _page(pages[index - 1]);
                                    }
                                    return Row(
                                      mainAxisAlignment: .center,
                                      children: [
                                        _page(pages[index]),
                                        _page(pages[index - 1]),
                                      ],
                                    );
                                  }
                                  return _page(pages[index]);
                                },
                                itemCount: orientation == .portrait
                                    ? pages.length
                                    : book.pageCount % 2 == 0
                                    ? ((pages.length - 2) / 2).toInt() + 2
                                    : ((pages.length - 1) / 2).toInt() + 1,
                                onPageChanged: (value) =>
                                    _onPageChanged(value, orientation),
                              ),
                            ),
                            GestureDetector(onDoubleTapDown: _onDoubleTapDown),
                          ],
                        );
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
