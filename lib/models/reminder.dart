class Reminder{
  String id;
  String title;
  String description;
  DateTime dateTime;

  Reminder({required this.id,required this.title, required this.description, required this.dateTime});
  factory Reminder.fromJson(Map<String, dynamic> json) {
    return Reminder(
      id:json['id'],
      title: json['title'],
      description: json['description'],
      dateTime: DateTime.parse(json['dateTime']),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id':id,
      'title': title,
      'description': description,
      'dateTime': dateTime.toIso8601String(),
    };
  }
}