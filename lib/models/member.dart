class Member {
  const Member({
    required this.id,
    required this.name,
    required this.batch,
    required this.occupation,
    required this.city,
    required this.email,
    required this.phone,
    required this.about,
    required this.skills,
    required this.photo,
    required this.socialLinks,
  });

  final String id;
  final String name;
  final int batch;
  final String occupation;
  final String city;
  final String email;
  final String phone;
  final String about;
  final List<String> skills;
  final String photo;
  final Map<String, String> socialLinks;

  factory Member.fromJson(Map<String, dynamic> json) {
    return Member(
      id: json['id'] as String,
      name: json['name'] as String,
      batch: json['batch'] as int,
      occupation: json['occupation'] as String,
      city: json['city'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      about: json['about'] as String,
      skills: (json['skills'] as List<dynamic>).cast<String>(),
      photo: json['photo'] as String,
      socialLinks: (json['socialLinks'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(key, value as String),
      ),
    );
  }
}
