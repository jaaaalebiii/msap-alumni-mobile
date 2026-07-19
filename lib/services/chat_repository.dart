import '../core/constants/app_assets.dart';
import '../models/chat.dart';
import 'json_asset_loader.dart';

abstract class ChatRepository {
  Future<List<Chat>> fetchChats();
}

class DummyChatRepository implements ChatRepository {
  DummyChatRepository({JsonAssetLoader? loader}) : _loader = loader ?? const JsonAssetLoader();

  final JsonAssetLoader _loader;

  @override
  Future<List<Chat>> fetchChats() async {
    final raw = await _loader.loadList(AppAssets.chatsData);
    return raw.map((item) => Chat.fromJson(item as Map<String, dynamic>)).toList();
  }
}
