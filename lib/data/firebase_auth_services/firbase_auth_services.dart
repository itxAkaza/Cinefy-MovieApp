import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<UserCredential> signup(String email, String password) async
  {
    return await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

  }

  Future<UserCredential> login(String email, String password) async
  {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

  }

  Future<UserCredential> signInAnonymously() async
  {
    return await _auth.signInAnonymously();
  }

  Future<void> signOut() async
  {
    await _auth.signOut();
  }



}
