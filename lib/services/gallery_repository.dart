import '../core/constants/app_assets.dart';
import '../models/gallery_album.dart';
import 'json_asset_loader.dart';

abstract class GalleryRepository {
  Future<List<GalleryAlbum>> fetchAlbums();
}

class DummyGalleryRepository implements GalleryRepository {
  DummyGalleryRepository({JsonAssetLoader? loader}) : _loader = loader ?? const JsonAssetLoader();

  final JsonAssetLoader _loader;

  @override
  Future<List<GalleryAlbum>> fetchAlbums() async {
    final raw = await _loader.loadList(AppAssets.galleryData);
    return raw.map((item) => GalleryAlbum.fromJson(item as Map<String, dynamic>)).toList();
  }
}
