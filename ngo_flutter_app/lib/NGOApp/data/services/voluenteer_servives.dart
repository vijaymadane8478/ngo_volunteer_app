import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ngo_flutter_app/NGOApp/data/models/voluenteer_model.dart';

class VolunteerService {
  final CollectionReference _volunteerCollection = FirebaseFirestore.instance
      .collection('volunteers');

  Future<void> addVolunteer(VolunteerModel volunteer) async {
    await _volunteerCollection.add(volunteer.toMap());
  }

  Future<List<VolunteerModel>> fetchVolunteers() async {
    final snapshot = await _volunteerCollection.get();
    return snapshot.docs
        .map(
          (doc) => VolunteerModel.fromMap(
            doc.data() as Map<String, dynamic>,
            doc.id,
          ),
        )
        .toList();
  }
}
