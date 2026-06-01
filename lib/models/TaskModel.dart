import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  final String id;
  final String title;
  final String category;
  final int duration;
  final bool isCompleted;
  final int currentProgress; // % 0-100
  final int xpReward;
  final int coinReward;
  final DateTime createdAt;

  TaskModel({
    required this.id,
    required this.title,
    required this.category,
    required this.duration,
    this.isCompleted = false,
    this.currentProgress = 0,
    this.xpReward = 10,
    this.coinReward = 5,
    required this.createdAt,
  });

  factory TaskModel.fromMap(Map<String, dynamic> data, String id) {
    return TaskModel(
      id: id,
      title: data['title'] ?? '',
      category: data['category'] ?? 'Genel',
      duration: data['duration'] ?? 25,
      isCompleted: data['isCompleted'] ?? false,
      currentProgress: data['currentProgress'] ?? 0,
      xpReward: data['xpReward'] ?? 10,
      coinReward: data['coinReward'] ?? 5,
      createdAt: (data['createdAt'] is Timestamp) 
          ? (data['createdAt'] as Timestamp).toDate() 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'duration': duration,
      'isCompleted': isCompleted,
      'currentProgress': currentProgress,
      'xpReward': xpReward,
      'coinReward': coinReward,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
