class GalleryAlbum {
  const GalleryAlbum({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.cover,
    required this.images,
  });

  final String id;
  final String title;
  final String subtitle;
  final String cover;
  final List<String> images;

  factory GalleryAlbum.fromJson(Map<String, dynamic> json) {
    return GalleryAlbum(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      cover: json['cover'] as String,
      images: (json['images'] as List<dynamic>).cast<String>(),
    );
  }
}
