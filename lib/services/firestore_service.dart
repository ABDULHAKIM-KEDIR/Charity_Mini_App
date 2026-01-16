import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Future<void> saveUser(String uid, String name, String email) async {
    try {
      await _db.collection('users').doc(uid).set({
        'uid': uid,
        'name': name,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
        'role': 'user', 
      });
    } catch (e) {
      print("Error saving user: $e");
    }
  }


  static Stream<QuerySnapshot> getCampaigns() {
    return _db.collection('campaigns')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

 
  static Future<void> addCampaign(Map<String, dynamic> campaignData) async {
    try {
      await _db.collection('campaigns').add({
        ...campaignData,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print("Error adding campaign: $e");
      rethrow;
    }
  }


  static Future<void> updateCampaign(String docId, Map<String, dynamic> updates) async {
    try {
      await _db.collection('campaigns').doc(docId).update(updates);
    } catch (e) {
      print("Error updating campaign: $e");
    }
  }

  static Future<void> deleteCampaign(String docId) async {
    try {
      await _db.collection('campaigns').doc(docId).delete();
    } catch (e) {
      print("Error deleting campaign: $e");
    }
  }

  static Future<void> recordDonation({
    required String campaignId,
    required String donorEmail,
    required double amount,
  }) async {
    try {
      await _db.collection('donations').add({
        'campaignId': campaignId,
        'donorEmail': donorEmail,
        'amount': amount,
        'timestamp': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print("Error recording donation: $e");
    }
  }
}