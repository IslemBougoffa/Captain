import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String _normalizePhone(String phone) {
    // خليها 8 أرقام فقط مثلا
    return phone.trim();
  }

  Future<void> signUpDriver({
    required String name,
    required String email,
    required String phoneNumber,
    required String password,
    required String deliveryCategory,
  }) async {
    final phone = _normalizePhone(phoneNumber);

    // 1) نعمل إنشاء user في Auth (بعدها يصبح authenticated)
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = cred.user!;
    final uid = user.uid;
    final token = await user.getIdToken();

    final driverRef = _db.collection('drivers').doc(uid);
    final phoneIndexRef = _db.collection('phone_index').doc(phone);

    final vehicleDetails = {"brand": "", "model": "", "licensePlate": ""};

    try {
      // 2) Transaction: يمنع تكرار الهاتف + يكتب driver doc
      await _db.runTransaction((tx) async {
        final phoneSnap = await tx.get(phoneIndexRef);

        if (phoneSnap.exists) {
          throw FirebaseAuthException(
            code: 'phone-already-used',
            message: 'Ce numéro de téléphone est déjà utilisé.',
          );
        }

        // احجز الهاتف
        tx.set(phoneIndexRef, {
          "uid": uid,
          "createdAt": FieldValue.serverTimestamp(),
        });

        // اكتب بيانات السائق
        tx.set(driverRef, {
          "name": name,
          "email": email.trim(),
          "phoneNumber": phone,
          "deliveryCategory": deliveryCategory,
          "validated": false,
          "isAdmin": false,
          "account": 0,
          "vehicleDetails": vehicleDetails,
          "token": token,
          "createdAt": FieldValue.serverTimestamp(),
          "lastActivity": FieldValue.serverTimestamp(),
        });
      });
    } catch (e) {
      // لو فشل (مثلا phone موجود) نحذف user من Auth حتى ما يبقاش حساب “يتيم”
      await user.delete();
      rethrow;
    }
  }

  Future<Map<String, dynamic>> loginDriver({
    required String email,
    required String password,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = cred.user!;
    final uid = user.uid;
    final token = await user.getIdToken();

    final doc = await _db.collection('drivers').doc(uid).get();
    if (!doc.exists) {
      throw Exception("Informations du conducteur introuvables.");
    }

    final data = doc.data()!;
    return {"uid": uid, "token": token, ...data};
  }
}