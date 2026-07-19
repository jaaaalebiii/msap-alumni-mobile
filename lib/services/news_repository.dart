import '../core/constants/app_assets.dart';
import '../models/news.dart';
import 'json_asset_loader.dart';

abstract class NewsRepository {
  Future<List<NewsItem>> fetchNews();
}

class DummyNewsRepository implements NewsRepository {
  DummyNewsRepository({JsonAssetLoader? loader}) : _loader = loader ?? const JsonAssetLoader();

  final JsonAssetLoader _loader;

  @override
  Future<List<NewsItem>> fetchNews() async {
    final raw = await _loader.loadList(AppAssets.newsData);
    return raw.map((item) => NewsItem.fromJson(item as Map<String, dynamic>)).toList();
  }
}
