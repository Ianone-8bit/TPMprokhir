class HabitModel {
  final int? id;
  final String title;
  final String category; // Misal: Health, Productivity, Finance
  final String timeOfDay; // Misal: Morning, Afternoon, Night
  final int isCompletedToday; // 0 = false, 1 = true (SQLite tidak punya tipe boolean)

  HabitModel({
    this.id,
    required this.title,
    required this.category,
    required this.timeOfDay,
    this.isCompletedToday = 0,
  });

  // Konversi dari Model ke Map (Untuk insert ke SQLite)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'timeOfDay': timeOfDay,
      'isCompletedToday': isCompletedToday,
    };
  }

  // Konversi dari Map SQLite kembali ke Model
  factory HabitModel.fromMap(Map<String, dynamic> map) {
    return HabitModel(
      id: map['id'],
      title: map['title'],
      category: map['category'],
      timeOfDay: map['timeOfDay'],
      isCompletedToday: map['isCompletedToday'],
    );
  }
}