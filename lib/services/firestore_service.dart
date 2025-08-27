import 'package:cloud_firestore/cloud_firestore.dart';
class FirestoreService {
  final _db = FirebaseFirestore.instance;
  Future<String> createCall(List<String> participantIds) async {
    final ref = _db.collection('calls').doc();
    await ref.set({
      'id': ref.id,
      'participantIds': participantIds,
      'createdAt': DateTime.now().toUtc().toIso8601String(),
      'endedAt': null,
    });
    return ref.id;
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> transcriptStream(String callId) {
    return _db.collection('calls').doc(callId).collection('transcripts')
        .orderBy('ts')
        .snapshots();
  }
  Future<void> addTranscriptChunk(String callId, Map<String, dynamic> chunk)
  async {
    await
    _db.collection('calls').doc(callId).collection('transcripts').add(chunk);
  }
  Future<DocumentSnapshot<Map<String, dynamic>>> getCall(String callId) {
    return _db.collection('calls').doc(callId).get();
  }
}