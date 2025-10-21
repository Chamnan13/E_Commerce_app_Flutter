import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<User?> registerUser({
    required String email,
    required String password,
    required String name,
    required String gender,
    required String maritalStatus,
    required String phone,
    required String address,
  }) async {
    try {
      UserCredential userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _firestore.collection('users').doc(userCred.user!.uid).set({
        'uid': userCred.user!.uid,
        'email': email,
        'name': name,
        'gender': gender,
        'maritalStatus': maritalStatus,
        'phone': phone,
        'address': address,
        'photoUrl': '', // you can update this later
      });

      return userCred.user;
    } catch (e) {
      print("Registration error: $e");
      return null;
    }
  }

  Future<User?> loginUser(String email, String password) async {
    try {
      UserCredential userCred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCred.user;
    } catch (e) {
      print("Login error: $e");
      return null;
    }
  }

  Future<bool> checkEmailExists(String email) async {
    final methods = await _auth.fetchSignInMethodsForEmail(email);
    return methods.isNotEmpty;
  }

  Future<void> logoutUser() async {
    await _auth.signOut();
  }

  Future<DocumentSnapshot?> getUserProfile() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return null;
    return await _firestore.collection('users').doc(uid).get();
  }
}
