import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/event_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class EventsServices {
  static Future<List<EventModel>> getAllEvents() async {
    CollectionReference<EventModel> collection = _getEventsCollection();
    QuerySnapshot<EventModel> snapshot = await collection.get();
    List<EventModel> events = snapshot.docs.map((e) => e.data()).toList();
    return events;
  }

  static Future<List<EventModel>> getFilteredEvents(int catId) async {
    CollectionReference<EventModel> collection = _getEventsCollection();
    QuerySnapshot<EventModel> snapshot = await collection
        .where('categoryId', isEqualTo: catId)
        .get();
    List<EventModel> events = snapshot.docs.map((e) => e.data()).toList();
    return events;
  }

  static Future<void> createNewEvent(EventModel event) async {
    CollectionReference<EventModel> collection = _getEventsCollection();
    DocumentReference doc = collection.doc();
    event.id = doc.id;
    await doc.set(event);
  }

  static CollectionReference<EventModel> _getEventsCollection() {
    CollectionReference<EventModel> collection = FirebaseFirestore.instance
        .collection('enents')
        .withConverter<EventModel>(
          fromFirestore: (snapshot, options) =>
              EventModel.fromJson(snapshot.data()!),
          toFirestore: (value, options) => value.toJson(),
        );
    return collection;
  }

  static Future<void> updateEvent(EventModel event) async {
    if (event.id == null) {
      throw Exception("Event ID is missing");
    }

    CollectionReference<EventModel> collection = _getEventsCollection();
    DocumentReference<EventModel> doc = collection.doc(event.id);

    await doc.update(event.toJson());
  }

  static Future<void> deleteEvent(String eventId) async {
    CollectionReference<EventModel> collection = _getEventsCollection();
    DocumentReference<EventModel> doc = collection.doc(eventId);

    await doc.delete();
  }

  static Stream<QuerySnapshot<EventModel>> getFavEventsStream(String userId) {
    return _getEventsCollection()
        .where('isFav', isEqualTo: true)
        .where('userId', isEqualTo: userId)
        .snapshots();
  }

  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  static bool isInitialized = false;
  static Future<void> _initSiginIn() async {
    if (!isInitialized) {
      await _googleSignIn.initialize(
        serverClientId:
            "176941530185-dtiogjo5anvd9o15l0j17huf8b3esj4o.apps.googleusercontent.com",
      );
    }
    isInitialized = true;
  }

  static Future<UserCredential> signInWithGoogle() async {
    _initSiginIn();
    GoogleSignInAccount account = await _googleSignIn.authenticate();
    final idToken = account.authentication.idToken;
    final authClient = account.authorizationClient;
    GoogleSignInClientAuthorization? auth = await authClient
        .authorizationForScopes(['email', 'profile']);
    final accessToken = auth?.accessToken;
    final credential = GoogleAuthProvider.credential(
      accessToken: accessToken,
      idToken: idToken,
    );
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }
}
