import 'package:cloud_firestore/cloud_firestore.dart';
class SummaryService {
  final _db = FirebaseFirestore.instance;

  Stream<Map<String, dynamic>?> summaryStream(String callId) {
    return _db.collection('calls').doc(callId).collection('summary')
        .limit(1)
        .snapshots()
        .map((s) => s.docs.isEmpty ? null : s.docs.first.data());
  }
}