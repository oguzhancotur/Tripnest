import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/trip_model.dart';

class TripRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
  final Uuid _uuid;

  TripRepository({
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
    Uuid? uuid,
  })
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance,
        _uuid = uuid ?? const Uuid();

  Future<List<Trip>> fetchTrips() async {
    final response = await rootBundle.loadString('assets/data/travels.json');
    final List<dynamic> data = jsonDecode(response);
    return data.map((e) => Trip.fromJson(e['id'], e)).toList();
  }

  Future<void> toggleFavoriteStatus(String tripId, bool isFavorite) async {
    final userId = _firebaseAuth.currentUser?.uid;
    if (userId == null) return;

    final userFavoritesRef = _firestore.collection('users').doc(userId).collection('favorites');

    if (isFavorite) {
      await userFavoritesRef.doc(tripId).set({'isFavorite': true});
    } else {
      await userFavoritesRef.doc(tripId).delete();
    }
  }

  Future<List<String>> getFavoriteTripIds() async {
    final userId = _firebaseAuth.currentUser?.uid;
    if (userId == null) return [];

    final userFavoritesRef = _firestore.collection('users').doc(userId).collection('favorites');
    final snapshot = await userFavoritesRef.get();

    return snapshot.docs.map((doc) => doc.id).toList();
  }
}
