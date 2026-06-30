class Insight {
  final String title;
  final String message;

  Insight({required this.title, required this.message});

  factory Insight.fromJson(Map<String, dynamic> json) {
    return Insight(
      title: json['title'],
      message: json['message'],
    );
  }
}

