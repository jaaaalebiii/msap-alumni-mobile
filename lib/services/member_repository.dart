import '../core/constants/app_assets.dart';
import '../models/member.dart';
import 'json_asset_loader.dart';

abstract class MemberRepository {
  Future<List<Member>> fetchMembers();
}

class DummyMemberRepository implements MemberRepository {
  DummyMemberRepository({JsonAssetLoader? loader}) : _loader = loader ?? const JsonAssetLoader();

  final JsonAssetLoader _loader;

  @override
  Future<List<Member>> fetchMembers() async {
    final raw = await _loader.loadList(AppAssets.membersData);
    return raw.map((item) => Member.fromJson(item as Map<String, dynamic>)).toList();
  }
}
