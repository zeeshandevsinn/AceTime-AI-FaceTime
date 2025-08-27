class Message {
  final String id;
  final String senderId;
  final String text;
  final DateTime createdAt;
  Message({required this.id, required this.senderId, required this.text,
    required this.createdAt});
  Map<String, dynamic> toMap() => {
    'id': id,
    'senderId': senderId,
    'text': text,
    'createdAt': createdAt.toUtc().toIso8601String(),
  };
  factory Message.fromMap(Map<String, dynamic> map) => Message(
    id: map['id'],
    senderId: map['senderId'],
    text: map['text'],
    createdAt: DateTime.parse(map['createdAt']).toLocal(),
  );
}