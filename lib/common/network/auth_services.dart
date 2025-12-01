import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  static Future<UserModel?> login(String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return await getUserInfo(credential.user!.uid);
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
      addUserInfo(user);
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

  static Future<void> addUserInfo(UserModel user) async {
    CollectionReference<UserModel> userCollection = _getUserCollection();
    await userCollection.doc(user.uid).set(user);
  }

  static Future<UserModel?> getUserInfo(String uid) async {
    CollectionReference<UserModel> users = _getUserCollection();
    DocumentSnapshot<UserModel> doc = await users.doc(uid).get();
    UserModel? user = await doc.data();
    if (user != null) {
      List<EventModel> events = await getUserFavEvents(uid);
      user.favEvents = events;
    }
    return user;
  }

  static CollectionReference<EventModel> _getUserFavCollection(String uid) {
    CollectionReference<EventModel> userFavCollection = _getUserCollection()
        .doc(uid)
        .collection('Fav_Events')
        .withConverter<EventModel>(
          fromFirestore: (snapshot, options) =>
              EventModel.fromJson(snapshot.data()!),
          toFirestore: (value, options) => value.toJson(),
        );
    return userFavCollection;
  }

  static Future<List<EventModel>> getUserFavEvents(String uid) async {
    CollectionReference<EventModel> userFavCollection = _getUserFavCollection(
      uid,
    );
    QuerySnapshot<EventModel> Snapshot = await userFavCollection.get();
    return Snapshot.docs.map((e) => e.data()).toList();
  }

  static Future<void> addFavEvent(String uid, EventModel event) async {
    CollectionReference<EventModel> Collection = _getUserFavCollection(uid);
    DocumentReference doc = Collection.doc(event.id);
    await doc.set(event);
  }

  static Future<void> removeFavEvent(String uid, String eventId) async {
    CollectionReference<EventModel> Collection = _getUserFavCollection(uid);
    await Collection.doc(eventId).delete();
  }
}
