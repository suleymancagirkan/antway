import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:antway/models/TaskModel.dart';

class TaskService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Kullanıcının görevlerini getir
  Stream<List<TaskModel>> getTasks(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('tasks')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TaskModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Yeni görev ekle
  Future<void> addTask(String uid, TaskModel task) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('tasks')
        .add(task.toMap());
  }

  // Görevi tamamla
  Future<void> completeTask(String uid, String taskId) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('tasks')
        .doc(taskId)
        .update({
          'isCompleted': true,
          'currentProgress': 100,
        });
  }

  // İlerlemeyi güncelle
  Future<void> updateTaskProgress(String uid, String taskId, int progress) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('tasks')
        .doc(taskId)
        .update({'currentProgress': progress});
  }

  // Görevi tamamla/tamamlama
  Future<void> toggleTaskStatus(String uid, String taskId, bool currentStatus) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('tasks')
        .doc(taskId)
        .update({'isCompleted': !currentStatus});
  }
}
