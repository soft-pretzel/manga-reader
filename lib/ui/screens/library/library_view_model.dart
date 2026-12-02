import 'package:signals/signals.dart';

import '../../../data/models/library_item.dart';
import '../../../data/models/server/server.dart';
import '../../../data/repositories/server_repository.dart';
import '../../../utils/result.dart';

class LibraryViewModel {
  LibraryViewModel({required this._serverRepository}) {
    load = action0(_load)..call();
  }

  final ServerRepository _serverRepository;

  late final Function addServer;
  late final Function load;

  StreamSignal<List<LibraryItem>>? _items;

  StreamSignal<List<LibraryItem>>? get items => _items;

  Future<Result<void>> _load() async {
    final result = await _serverRepository.watchAllServers();
    if (result is Ok<Stream<List<Server>>>) {
      _items = result.value.toStreamSignal();
    }
    return result;
  }

  Future<Result<void>> _addServer({
    String? apiKey,
    String? name,
    String? password,
    required ServerType type,
    required String url,
    String? username,
  }) async {
    return await _serverRepository.addServer(
      apiKey: apiKey,
      name: name,
      password: password,
      type: type,
      url: url,
      username: username,
    );
  }
}
