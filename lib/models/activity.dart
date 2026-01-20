import 'package:cloud_firestore/cloud_firestore.dart';

class Activity {
  final String id;
  final String title;
  final DateTime date;
  final bool completed;
  final int notificationId;

  Activity({
    required this.id,
    required this.title,
    required this.date,
    required this.completed,
    required this.notificationId,
  });

  /// สำหรับบันทึกลง Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'date': Timestamp.fromDate(date),
      'completed': completed,
      'notificationId': notificationId,
      'createdAt': Timestamp.now(),
    };
  }

  /// สำหรับอ่านจาก Firestore
  factory Activity.fromFirestore(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return Activity(
      id: documentId,
      title: map['title'] ?? '',
      date: (map['date'] as Timestamp).toDate(),
      completed: map['completed'] ?? false,
      notificationId: map['notificationId'] ?? 0,
    );
  }
}
