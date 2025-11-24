import 'package:firebase_auth/firebase_auth.dart';

class FirebaseHelper {
  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static String getCurrentUserId() {
    final user = _auth.currentUser;
    return user?.uid??"";
  }
}
