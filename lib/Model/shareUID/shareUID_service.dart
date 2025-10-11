import 'package:firebase_auth/firebase_auth.dart';

class GetUID {
String getCurrentUserUid() {
  User? user = FirebaseAuth.instance.currentUser;
  return user!.uid;
}
}