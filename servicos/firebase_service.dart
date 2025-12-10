import 'package:cloud_firestore/cloud_firestore.dart';
import '../modelos/conversao_model.dart';

class FirebaseService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _collection = 'conversoes';

  static Future<bool> salvarConversao(ConversaoModel conversao) async {
    try {
      await _firestore.collection(_collection).add(conversao.toJson());
      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<List<ConversaoModel>> lerHistorico() async {
    try {
      final querySnapshot = await _firestore
          .collection(_collection)
          .orderBy('data', descending: true)
          .limit(50)
          .get();

      return querySnapshot.docs
          .map((doc) => ConversaoModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      return [];
    }
  }

  static Future<bool> limparHistorico() async {
    try {
      final querySnapshot = await _firestore.collection(_collection).get();
      
      for (var doc in querySnapshot.docs) {
        await doc.reference.delete();
      }
      
      return true;
    } catch (e) {
      return false;
    }
  }
}