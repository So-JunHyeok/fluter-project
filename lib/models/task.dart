class Task {
  final String id;
  String title;
  String time;
  int duration;
  int points;
  String category;
  bool completed;
  List<int>? days; // weekly repeat days (0=Sun...6=Sat)
  bool isWeekly;

  Task({
    required this.id,
    required this.title,
    required this.time,
    required this.duration,
    required this.points,
    required this.category,
    this.completed = false,
    this.days,
    this.isWeekly = false,
  });

  Task copyWith({
    String? title,
    String? time,
    int? duration,
    int? points,
    String? category,
    bool? completed,
    List<int>? days,
    bool? isWeekly,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      time: time ?? this.time,
      duration: duration ?? this.duration,
      points: points ?? this.points,
      category: category ?? this.category,
      completed: completed ?? this.completed,
      days: days ?? this.days,
      isWeekly: isWeekly ?? this.isWeekly,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'time': time,
    'duration': duration,
    'points': points,
    'category': category,
    'completed': completed,
    'days': days,
    'isWeekly': isWeekly,
  };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'],
    title: json['title'],
    time: json['time'],
    duration: json['duration'],
    points: json['points'],
    category: json['category'],
    completed: json['completed'] ?? false,
    days: json['days'] != null ? List<int>.from(json['days']) : null,
    isWeekly: json['isWeekly'] ?? false,
  );
}