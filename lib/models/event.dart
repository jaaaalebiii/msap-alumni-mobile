class Event {
  const Event({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    required this.banner,
    required this.isUpcoming,
  });

  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String location;
  final String banner;
  final bool isUpcoming;

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      date: DateTime.parse(json['date'] as String),
      location: json['location'] as String,
      banner: json['banner'] as String,
      isUpcoming: json['isUpcoming'] as bool,
    );
  }
}
