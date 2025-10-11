import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task_app/Model/shareUID/shareUID_service.dart';

class LocalNotePad {}

class CloudNotePad {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  FirebaseFirestore get firestore => _firestore;
  final userID = GetUID();

  Future<void> addNote(String title, String? content) async {
    await _firestore.collection('notes').add({
      'title': title,
      'content': content,
    });
  }

  Future<void> deleteNote(String id) async {
    await _firestore.collection('notes').doc(id).delete();
  }

  Future<void> updateNote(String id, String title, String? content) async {
    await _firestore.collection('notes').doc(id).update({
      'title': title,
      'content': content,
    });
  }
}
