import 'package:cloud_firestore/cloud_firestore.dart';
class TranscriptionService {
  final _db = FirebaseFirestore.instance;
  Stream<String> liveTranscriptText(String callId) {
    return _db.collection('calls').doc(callId).collection('transcripts')
        .orderBy('ts')
        .snapshots()
        .map((snap) => snap.docs.map((d) => d.data()['text'] as String).join(''));
  }
}
