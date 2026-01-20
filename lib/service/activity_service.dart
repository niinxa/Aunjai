import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/activity.dart';

class ActivityService {
  final CollectionReference activities =
      FirebaseFirestore.instance.collection('activities');

  // ================= ADD =================
  Future<void> addActivity(Activity activity) async {
    try {
      await activities.add(activity.toMap());
    } catch (e) {
      print('Error adding activity: $e');
      rethrow;
    }
  }

  // ================= UPDATE =================
  Future<void> updateActivityCompleted(
      String docId,
      bool completed,
      ) async {
    await activities.doc(docId).update({
      'completed': completed,
    });
  }

  // ================= DELETE =================
  Future<void> deleteActivity(String docId) async {
    await activities.doc(docId).delete();
  }

  // ================= READ (Realtime) =================
  Stream<List<Activity>> getActivitiesStream() {
    return activities
        .orderBy('date')
        .snapshots()
        .map((snapshot) {
      print('จำนวนกิจกรรม: ${snapshot.docs.length}');

      return snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        return Activity.fromFirestore(
          data,
          doc.id, // ✅ สำคัญมาก
        );
      }).toList();
    });
  }
}
