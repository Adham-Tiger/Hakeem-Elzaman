import 'package:hive/hive.dart';

class ChatHistory {
  final String? id; // Firestore document ID (null for local Hive entries)
  final String title;
  final String content;
  final DateTime date;

  ChatHistory({
    this.id,
    required this.title,
    required this.content,
    required this.date,
  });
}

class ChatHistoryAdapter extends TypeAdapter<ChatHistory> {
  @override
  final int typeId = 0;

  @override
  ChatHistory read(BinaryReader reader) {
    return ChatHistory(
      title: reader.readString(),
      content: reader.readString(),
      date: DateTime.parse(reader.readString()),
    );
  }

  @override
  void write(BinaryWriter writer, ChatHistory obj) {
    writer.writeString(obj.title);
    writer.writeString(obj.content);
    writer.writeString(obj.date.toIso8601String());
  }
}
