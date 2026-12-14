import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/core/data/models/event_model.dart';
import 'package:firebase_core/firebase_core.dart';

abstract class FireStoreServices {
  static CollectionReference<EventModel> _getCollectionRef() {
    return FirebaseFirestore.instance
        .collection(EventModel.collectionName)
        .withConverter<EventModel>(
          fromFirestore: (snapshot, _) {
            return EventModel.fromFireStore(snapshot.data()!);
          },
          toFirestore: (data, _) {
            return data.toFirestore();
          },
        );
  }

  static Future<bool> addNewEvent(EventModel data) async {
    try {
      var collectionRef = _getCollectionRef();
      var docRef = collectionRef.doc();
      data.eventID = docRef.id;
      await docRef.set(data);
      return await Future.value(true);
    } catch (e) {
      return await Future.value(false);
    }
  }

  static Future<List<EventModel>> getEvents() async {
    final collectionRef = _getCollectionRef();
    final data = await collectionRef.get();
    List<EventModel> events = [];
    for (var event in data.docs) {
      events.add(event.data());
    }
    return events;
  }

  static Stream<QuerySnapshot<EventModel>> getStreamEvents() {
    final collectionRef = _getCollectionRef();
    return collectionRef.snapshots();
  }

  static Stream<QuerySnapshot<EventModel>> getStreamFavorite() {
    final collectionRef = _getCollectionRef().where(
      "isFavorite",
      isEqualTo: true,
    );
    return collectionRef.snapshots();
  }

  static Future<bool> updateEvent(EventModel event) async {
    try {
      final collectionRef = _getCollectionRef();
      await collectionRef.doc(event.eventID).update(event.toFirestore());
      return await Future.value(true);
    } catch (e) {
      return await Future.value(false);
    }
  }

  static Future<bool> deleteEvent(EventModel event) async {
    try {
      final collectionRef = _getCollectionRef();
      await collectionRef.doc(event.eventID).delete();
      return await Future.value(true);
    } catch (e) {
      return await Future.value(false);
    }
  }
}
