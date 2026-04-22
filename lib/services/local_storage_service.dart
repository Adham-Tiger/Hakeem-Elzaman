import 'package:hive/hive.dart';
import '../models/chat_history.dart';

class LocalStorageService {
  final Box<ChatHistory> _box = Hive.box<ChatHistory>('chat_history');

  List<ChatHistory> getAllHistory() {
    return _box.values.toList().reversed.toList();
  }

  Future<void> saveChat(ChatHistory chat) async {
    await _box.add(chat);
  }
}
