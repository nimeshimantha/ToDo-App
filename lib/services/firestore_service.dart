import 'package:cloud_firestore/cloud_firestore.dart';


class FirestoreService {
  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _todosCol(String uid) =>
  _db.collection('users').doc(uid).collection('todos');


  Stream<QuerySnapshot<Map<String, dynamic>>> todosStream(String uid) {
    return _todosCol(uid).orderBy('createdAt', descending: true).snapshots();
  }


  Future<void> addTodo({required String uid, required String title, String? note}) async {
    await _todosCol(uid).add({
      'title': title.trim(),
      'note': (note ?? '').trim(),
      'done': false,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }


  Future<void> toggleDone({required String uid, required String id, required bool done}) async {
    await _todosCol(uid).doc(id).update({'done': done});
  }


  Future<void> deleteTodo({required String uid, required String id}) async {
    await _todosCol(uid).doc(id).delete();
  }
}