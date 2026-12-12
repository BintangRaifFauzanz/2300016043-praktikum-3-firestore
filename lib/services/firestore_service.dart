import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

class FirestoreService {
  final tasksRef = FirebaseFirestore.instance.collection('tasks');

  Future<void> addTask(String title) async {
    await tasksRef.add({
      'title': title,
      'isDone': false,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  Stream<List<Task>> getTasks() {
    return tasksRef
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Task.fromDoc(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> toggleDone(String id, bool value) async {
    await tasksRef.doc(id).update({'isDone': value});
  }

  Future<void> deleteTask(String id) async {
    await tasksRef.doc(id).delete();
  }
}
