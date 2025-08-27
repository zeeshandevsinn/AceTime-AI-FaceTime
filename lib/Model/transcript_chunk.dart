class TranscriptChunk {
  final String id;
  final String callId;
  final String speakerId; // uid or "system"
  final String text;
  final DateTime ts;
  TranscriptChunk({required this.id, required this.callId, required
  this.speakerId, required this.text, required this.ts});
  Map<String, dynamic> toMap() => {
    'id': id,
    'callId': callId,
    'speakerId': speakerId,
    'text': text,
    'ts': ts.toUtc().toIso8601String(),
  };
}