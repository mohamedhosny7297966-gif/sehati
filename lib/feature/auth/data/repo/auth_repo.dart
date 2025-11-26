import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthRepo {
  static Future<void> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  static Future<void> registerWithNameEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {

    UserCredential userCredential =
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );


    String uid = userCredential.user!.uid;


    await FirebaseFirestore.instance.collection("users").doc(uid).set({
      "name": name,
      "email": email,
    });
  }
}
