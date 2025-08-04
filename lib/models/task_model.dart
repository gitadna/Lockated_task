class Task {
  int? id;
  String title;
  String description;
  DateTime date;
  bool isReminderSet;

  Task({
    this.id,
    required this.title,
    required this.description,
    required this.date,
    this.isReminderSet = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'isReminderSet': isReminderSet ? 1 : 0,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      date: DateTime.parse(map['date']),
      isReminderSet: map['isReminderSet'] == 1,
    );
  }
}
