import 'package:hive/hive.dart';

@HiveType(typeId: 0)
class Post extends HiveObject {
  @HiveField(0)
  final int userId;
  @HiveField(1)
  final int id;
  @HiveField(2)
  final String title;
  @HiveField(3)
  final String body;

  Post({required this.userId, required this.id, required this.title, required this.body});

  factory Post.fromJson(Map<String, dynamic> j) {
    return Post(
      userId: j['userId'] as int,
      id: j['id'] as int,
      title: j['title'] as String,
      body: j['body'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'id': id,
    'title': title,
    'body': body,
  };
}

class PostAdapter extends TypeAdapter<Post> {
  @override
  final int typeId = 0;

  @override
  Post read(BinaryReader reader) {
    final userId = reader.readInt();
    final id = reader.readInt();
    final title = reader.readString();
    final body = reader.readString();
    return Post(userId: userId, id: id, title: title, body: body);
  }

  @override
  void write(BinaryWriter writer, Post obj) {
    writer.writeInt(obj.userId);
    writer.writeInt(obj.id);
    writer.writeString(obj.title);
    writer.writeString(obj.body);
  }
}
