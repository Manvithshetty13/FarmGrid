import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  static FirebaseFirestore get firestore => FirebaseFirestore.instance;
  static FirebaseStorage get storage => FirebaseStorage.instance;
  static FirebaseAuth get auth => FirebaseAuth.instance;

  // Initialize Firebase
  static Future<void> initialize() async {
    await Firebase.initializeApp();
  }

  // Collections
  static CollectionReference get usersCollection => firestore.collection('users');
  static CollectionReference get productsCollection => firestore.collection('products');
  static CollectionReference get ordersCollection => firestore.collection('Orders');
  static CollectionReference get cartsCollection => firestore.collection('carts');
  static CollectionReference get notificationsCollection => firestore.collection('notifications');
  static CollectionReference get categoriesCollection => firestore.collection('Categories');

  // Storage references
  static Reference get profileImagesRef => storage.ref().child('profile_images');
  static Reference get productImagesRef => storage.ref().child('product_images');
}
