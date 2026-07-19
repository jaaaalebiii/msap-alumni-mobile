import '../core/constants/app_assets.dart';
import '../models/event.dart';
import 'json_asset_loader.dart';

abstract class EventRepository {
  Future<List<Event>> fetchEvents();
}

class DummyEventRepository implements EventRepository {
  DummyEventRepository({JsonAssetLoader? loader}) : _loader = loader ?? const JsonAssetLoader();

  final JsonAssetLoader _loader;

  @override
  Future<List<Event>> fetchEvents() async {
    final raw = await _loader.loadList(AppAssets.eventsData);
    return raw.map((item) => Event.fromJson(item as Map<String, dynamic>)).toList();
  }
}
