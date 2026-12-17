import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../shared/domain/entities/library_item.dart';
import '../../domain/use_cases/watch_library_items.dart';

part 'library_event.dart';
part 'library_state.dart';
part 'library_bloc.freezed.dart';

class LibraryBloc extends Bloc<LibraryEvent, LibraryState> {
  final WatchLibraryItems watchLibraryItems;

  LibraryBloc({required this.watchLibraryItems}) : super(const _Initial()) {
    on<_Started>(_onLibraryStarted);
  }

  Future<void> _onLibraryStarted(
    _Started event,
    Emitter<LibraryState> emit,
  ) async {
    emit(const _Loading());
    final stream = watchLibraryItems(event.parentId);
    await emit.forEach(
      stream,
      onData: (data) => _Success(data),
      onError: (error, _) => _Failure(error),
    );
  }
}
