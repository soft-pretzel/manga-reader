import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vector_math/vector_math_64.dart';

import '../providers/book_provider.dart';
import '../widgets/reader_menu.dart';

class ReaderPage extends ConsumerStatefulWidget {
  final int bookId;

  const ReaderPage({super.key, required this.bookId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ReaderPageState();
}

class _ReaderPageState extends ConsumerState<ReaderPage>
    with SingleTickerProviderStateMixin {
  Animation<Matrix4>? _animation;
  late final AnimationController _animationController;
  late int _currentPage;
  PageController? _pageController;
  final _transformationController = TransformationController();
  bool _shouldUpdateCurrentPage = false;

  void _onDoubleTapDown(TapDownDetails details) {
    if (_transformationController.value != .identity()) {
      ref.read(scrollableProvider.notifier).setTrue();
      _animation =
          Matrix4Tween(
            begin: _transformationController.value,
            end: .identity(),
          ).animate(
            CurveTween(curve: Curves.easeInOut).animate(_animationController),
          );
    } else {
      ref.read(scrollableProvider.notifier).setFalse();
      _animation =
          Matrix4Tween(
            begin: .identity(),
            end: .identity()
              ..translateByVector2(
                Vector2(-details.globalPosition.dx, -details.globalPosition.dy),
              )
              ..scaleByVector3(Vector3.all(2)),
          ).animate(
            CurveTween(curve: Curves.easeInOut).animate(_animationController),
          );
    }
    _animationController.forward(from: 0);
  }

  void _onInteractionEnd(_) {
    if (_transformationController.value.row0[0] == 1.0) {
      ref.read(scrollableProvider.notifier).setTrue();
    } else {
      ref.read(scrollableProvider.notifier).setFalse();
    }
  }

  void _onLongPressEnd(_) {
    _animation =
        Matrix4Tween(
          begin: _transformationController.value,
          end: .identity(),
        ).animate(
          CurveTween(curve: Curves.easeInOut).animate(_animationController),
        );
    _animationController.forward(from: 0);
  }

  void _onLongPressMoveUpdate(LongPressMoveUpdateDetails details) {
    _transformationController.value = .identity()
      ..translateByVector2(
        Vector2(
          (-details.globalPosition.dx * (2 - 1)) -
              details.localOffsetFromOrigin.dx * 10,
          (-details.globalPosition.dy * (2 - 1)) -
              details.localOffsetFromOrigin.dy * 10,
        ),
      )
      ..scaleByVector3(Vector3.all(2));
  }

  void _onLongPressStart(LongPressStartDetails details) {
    _animation =
        Matrix4Tween(
          begin: .identity(),
          end: .identity()
            ..translateByVector2(
              Vector2(-details.globalPosition.dx, -details.globalPosition.dy),
            )
            ..scaleByVector3(Vector3.all(2)),
        ).animate(
          CurveTween(curve: Curves.easeInOut).animate(_animationController),
        );
    _animationController.forward(from: 0);
  }

  void _onPageChanged(int value, Orientation orientation) {
    if (_shouldUpdateCurrentPage) {
      if (orientation == .landscape) {
        value = value * 2;
        if (value == 0) value++;
      } else {
        value++;
      }
      _currentPage = value;
      ref.read(setCurrentPageProvider(widget.bookId, value));
      if (ref.watch(menuVisibleProvider)) {
        SystemChrome.setEnabledSystemUIMode(.immersiveSticky);
        ref.read(menuVisibleProvider.notifier).state = false;
      }
    }
  }

  void _onTap() {
    if (ref.watch(menuVisibleProvider)) {
      SystemChrome.setEnabledSystemUIMode(.immersiveSticky);
      ref.read(menuVisibleProvider.notifier).state = false;
    } else {
      SystemChrome.setEnabledSystemUIMode(.edgeToEdge);
      ref.read(menuVisibleProvider.notifier).state = true;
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
          duration: const Duration(milliseconds: 250),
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
    _animationController.dispose();
    _pageController?.dispose();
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
            return ref
                .watch(pagesProvider(book))
                .when(
                  data: (pages) {
                    return OrientationBuilder(
                      builder: (context, orientation) {
                        _shouldUpdateCurrentPage = false;
                        if (_pageController == null) {
                          _currentPage = book.currentPage;
                          _pageController = PageController(
                            initialPage: orientation == .portrait
                                ? book.currentPage - 1
                                : ((book.currentPage - 1) / 2).round(),
                          );
                        } else {
                          if (orientation == .portrait) {
                            _pageController!.jumpToPage(_currentPage - 1);
                          } else {
                            _pageController!.jumpToPage(
                              ((_currentPage - 1) / 2).round(),
                            );
                          }
                        }
                        _shouldUpdateCurrentPage = true;
                        return Stack(
                          children: [
                            InteractiveViewer(
                              onInteractionEnd: _onInteractionEnd,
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
                                physics: ref.watch(scrollableProvider)
                                    ? null
                                    : const NeverScrollableScrollPhysics(),
                                reverse: true,
                              ),
                            ),
                            GestureDetector(
                              onDoubleTapDown: _onDoubleTapDown,
                              onLongPressEnd: _onLongPressEnd,
                              onLongPressMoveUpdate: _onLongPressMoveUpdate,
                              onLongPressStart: _onLongPressStart,
                              onTap: _onTap,
                            ),
                            if (ref.watch(menuVisibleProvider)) ReaderMenu(),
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
