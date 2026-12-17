part of 'library_bloc.dart';

@freezed
abstract class LibraryState with _$LibraryState {
  const factory LibraryState.initial() = _Initial;
  const factory LibraryState.loading() = _Loading;
  const factory LibraryState.success(List<LibraryItem> items) = _Success;
  const factory LibraryState.failure(Object error) = _Failure;
}
