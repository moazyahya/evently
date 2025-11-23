import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  static Future<UserModel?> login(String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return await _getUserInfo(credential.user!.uid);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw "No user found with this email";
      } else if (e.code == 'wrong-password') {
        throw "Incorrect password";
      } else if (e.code == 'invalid-credential') {
        throw "Invalid email or password";
      } else {
        throw "Something went wrong, please try again";
      }
    } catch (e) {
      print("LOGIN ERROR: $e");
      throw "Unexpected error occurred";
    }
  }

  static Future<void> registerNewUser(UserModel user, String password) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: user.email,
            password: password,
          );
      user.uid = credential.user!.uid;
      _addUserInfo(user);
    } on FirebaseAuthException catch (e) {
      throw e.message ?? "somting is wrong";
    } catch (e) {
      rethrow;
    }
  }

  static CollectionReference<UserModel> _getUserCollection() {
    CollectionReference<UserModel> users = FirebaseFirestore.instance
        .collection('users')
        .withConverter<UserModel>(
          fromFirestore: (snapshot, options) =>
              UserModel.fromJson(snapshot.data()!),
          toFirestore: (value, options) => value.toJson(),
        );
    return users;
  }

  static Future<void> _addUserInfo(UserModel user) async {
    CollectionReference<UserModel> userCollection = _getUserCollection();
    await userCollection.doc(user.uid).set(user);
  }

  static Future<UserModel?> _getUserInfo(String uid) async {
    CollectionReference<UserModel> users = _getUserCollection();
    DocumentSnapshot<UserModel> doc = await users.doc(uid).get();
    return doc.data();
  }

  logOut() {}
  updateUser(UserModel user) {}
  deleteUser() {}
}
