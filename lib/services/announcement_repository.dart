import '../core/constants/app_assets.dart';
import '../models/announcement.dart';
import 'json_asset_loader.dart';

abstract class AnnouncementRepository {
  Future<List<Announcement>> fetchAnnouncements();
}

class DummyAnnouncementRepository implements AnnouncementRepository {
  DummyAnnouncementRepository({JsonAssetLoader? loader}) : _loader = loader ?? const JsonAssetLoader();

  final JsonAssetLoader _loader;

  @override
  Future<List<Announcement>> fetchAnnouncements() async {
    final raw = await _loader.loadList(AppAssets.announcementsData);
    return raw.map((item) => Announcement.fromJson(item as Map<String, dynamic>)).toList();
  }
}
