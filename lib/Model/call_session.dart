class CallSession {
  final String id; // roomId
  final List<String> participantIds;

  final DateTime createdAt;
  final DateTime? endedAt;
  CallSession({required this.id, required this.participantIds, required
  this.createdAt, this.endedAt});
  Map<String, dynamic> toMap() => {
    'id': id,
    'participantIds': participantIds,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'endedAt': endedAt?.toUtc().toIso8601String(),
  };
}