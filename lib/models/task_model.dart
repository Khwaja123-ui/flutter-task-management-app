class Task {

  String title;
  bool isCompleted;

  Task({
    required this.title,
    this.isCompleted = false,
  });

  // Convert object to JSON
  Map<String, dynamic> toJson() {

    return {
      'title': title,
      'isCompleted': isCompleted,
    };
  }

  // Convert JSON to object
  factory Task.fromJson(Map<String, dynamic> json) {

    return Task(
      title: json['title'],
      isCompleted: json['isCompleted'],
    );
  }
}