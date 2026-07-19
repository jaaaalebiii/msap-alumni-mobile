import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/announcement.dart';
import '../models/chat.dart';
import '../models/event.dart';
import '../models/gallery_album.dart';
import '../models/member.dart';
import '../models/news.dart';
import '../services/announcement_repository.dart';
import '../services/chat_repository.dart';
import '../services/event_repository.dart';
import '../services/gallery_repository.dart';
import '../services/member_repository.dart';
import '../services/news_repository.dart';

final memberRepositoryProvider = Provider<MemberRepository>((ref) {
  return DummyMemberRepository();
});

final eventRepositoryProvider = Provider<EventRepository>((ref) {
  return DummyEventRepository();
});

final newsRepositoryProvider = Provider<NewsRepository>((ref) {
  return DummyNewsRepository();
});

final galleryRepositoryProvider = Provider<GalleryRepository>((ref) {
  return DummyGalleryRepository();
});

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return DummyChatRepository();
});

final announcementRepositoryProvider = Provider<AnnouncementRepository>((ref) {
  return DummyAnnouncementRepository();
});

final membersProvider = FutureProvider<List<Member>>((ref) {
  return ref.watch(memberRepositoryProvider).fetchMembers();
});

final eventsProvider = FutureProvider<List<Event>>((ref) {
  return ref.watch(eventRepositoryProvider).fetchEvents();
});

final newsProvider = FutureProvider<List<NewsItem>>((ref) {
  return ref.watch(newsRepositoryProvider).fetchNews();
});

final galleryProvider = FutureProvider<List<GalleryAlbum>>((ref) {
  return ref.watch(galleryRepositoryProvider).fetchAlbums();
});

final chatsProvider = FutureProvider<List<Chat>>((ref) {
  return ref.watch(chatRepositoryProvider).fetchChats();
});

final announcementsProvider = FutureProvider<List<Announcement>>((ref) {
  return ref.watch(announcementRepositoryProvider).fetchAnnouncements();
});
