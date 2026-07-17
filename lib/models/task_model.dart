enum TaskPriority { low, medium, high }
enum TaskStatus { created, inProgress, completed }

class TaskModel {
  final String id;
  final String title;
  final String? description;
  final DateTime date;
  final TaskStatus status;
  final bool isChecked;

  TaskModel({
    required this.id,
    required this.title,
    this.description,
    required this.date,
    required this.status,
    this.isChecked = false,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
      status: TaskStatus.values.firstWhere(
            (e) => e.toString() == 'TaskStatus.${json['status']}',
        orElse: () => TaskStatus.created,
      ),
      isChecked: json['isChecked'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'status': status.toString().split('.').last,
      'isChecked': isChecked,
    };
  }

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    TaskStatus? status,
    bool? isChecked,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      status: status ?? this.status,
      isChecked: isChecked ?? this.isChecked,
    );
  }
}