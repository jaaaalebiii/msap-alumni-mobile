class Announcement {
  const Announcement({
    required this.id,
    required this.title,
    required this.message,
    required this.date,
    required this.icon,
  });

  final String id;
  final String title;
  final String message;
  final DateTime date;
  final String icon;

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      date: DateTime.parse(json['date'] as String),
      icon: json['icon'] as String,
    );
  }
}
