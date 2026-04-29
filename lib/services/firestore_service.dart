import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/chat_history.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  static const String _collection = 'chats';

  /// حفظ محادثة جديدة في Firestore مرتبطة بمستخدم معين
  Future<void> saveChat(ChatHistory chat, String userId) async {
    await _db.collection(_collection).add({
      'userId': userId,
      'title': chat.title,
      'content': chat.content,
      'date': chat.date.toIso8601String(),
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  /// جلب محادثات المستخدم الحالي فقط كـ Stream
  Stream<List<ChatHistory>> watchAllChats(String userId) {
    return _db
        .collection(_collection)
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map(
                    (doc) => ChatHistory(
                      id: doc.id,
                      title: doc['title'] as String,
                      content: doc['content'] as String,
                      date: DateTime.parse(doc['date'] as String),
                    ),
                  )
                  .toList(),
        );
  }

  /// جلب محادثات المستخدم الحالي مرة واحدة
  Future<List<ChatHistory>> getAllChats(String userId) async {
    final snapshot =
        await _db
            .collection(_collection)
            .where('userId', isEqualTo: userId)
            .orderBy('timestamp', descending: true)
            .get();

    return snapshot.docs
        .map(
          (doc) => ChatHistory(
            id: doc.id,
            title: doc['title'] as String,
            content: doc['content'] as String,
            date: DateTime.parse(doc['date'] as String),
          ),
        )
        .toList();
  }

  /// حذف محادثة من Firestore
  Future<void> deleteChat(String docId) async {
    await _db.collection(_collection).doc(docId).delete();
  }
}
