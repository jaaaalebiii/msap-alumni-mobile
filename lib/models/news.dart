class NewsItem {
  const NewsItem({
    required this.id,
    required this.title,
    required this.date,
    required this.description,
    required this.image,
  });

  final String id;
  final String title;
  final DateTime date;
  final String description;
  final String image;

  factory NewsItem.fromJson(Map<String, dynamic> json) {
    return NewsItem(
      id: json['id'] as String,
      title: json['title'] as String,
      date: DateTime.parse(json['date'] as String),
      description: json['description'] as String,
      image: json['image'] as String,
    );
  }
}
