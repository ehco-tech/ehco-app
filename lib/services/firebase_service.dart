import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();

  factory FirebaseService() {
    return _instance;
  }

  FirebaseService._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Cache for user data
  Map<String, dynamic>? _cachedUserData;
  DateTime? _lastCacheTime;

  // Check if email exists by querying Firestore
  Future<bool> emailExists(String email) async {
    try {
      final docSnapshot = await _firestore.collection('users').doc(email).get();
      return docSnapshot.exists;
    } catch (e) {
      rethrow;
    }
  }

  // Create a new user with email and password
  Future<UserCredential> createUserWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Sign in with email and password
  Future<UserCredential> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      clearCache(); // Clear cache when signing out
      await _auth.signOut();
    } catch (e) {
      rethrow;
    }
  }

  // Create or update user data in Firestore
  Future<void> createOrUpdateUserData(
    String email,
    Map<String, dynamic> data,
  ) async {
    try {
      await _firestore
          .collection('users')
          .doc(email)
          .set(data, SetOptions(merge: true));
    } catch (e) {
      rethrow;
    }
  }

  // Get current user
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  // Send password reset email
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      rethrow;
    }
  }

  // Check if user is logged in
  bool isUserLoggedIn() {
    return _auth.currentUser != null;
  }

  // Get authentication state stream
  Stream<User?> authStateChanges() {
    return _auth.authStateChanges();
  }

  // Get user data by email
  Future<Map<String, dynamic>?> getUserDataByEmail(String email) async {
    try {
      final querySnapshot =
          await _firestore
              .collection('users')
              .where('email', isEqualTo: email)
              .limit(1)
              .get();

      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.first.data();
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // Get user data by uid
  Future<Map<String, dynamic>?> getUserDataByUid(String uid) async {
    try {
      final querySnapshot =
          await _firestore
              .collection('users')
              .where('uid', isEqualTo: uid)
              .limit(1)
              .get();

      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.first.data();
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // Get current user data with caching
  Future<Map<String, dynamic>?> getCurrentUserData({
    bool forceRefresh = false,
  }) async {
    try {
      final User? currentUser = getCurrentUser();

      // Return cached data if available and not forcing refresh
      if (!forceRefresh &&
          _cachedUserData != null &&
          _lastCacheTime != null &&
          DateTime.now().difference(_lastCacheTime!).inMinutes < 5) {
        // Cache expires after 5 minutes
        return _cachedUserData;
      }

      // Otherwise fetch fresh data
      if (currentUser != null && currentUser.email != null) {
        final userData = await getUserDataByEmail(currentUser.email!);

        // Cache the result
        if (userData != null) {
          _cachedUserData = userData;
          _lastCacheTime = DateTime.now();
        }

        return userData;
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // Clear the user data cache
  void clearCache() {
    _cachedUserData = null;
    _lastCacheTime = null;
  }

  // Update user profile
  Future<void> updateUserProfile(Map<String, dynamic> data) async {
    try {
      final User? currentUser = getCurrentUser();
      if (currentUser != null && currentUser.email != null) {
        await createOrUpdateUserData(currentUser.email!, data);

        // Update cache with new data
        if (_cachedUserData != null) {
          _cachedUserData!.addAll(data);
          _lastCacheTime = DateTime.now();
        }
      } else {
        throw Exception('No authenticated user found');
      }
    } catch (e) {
      rethrow;
    }
  }

  // Get user's selected categories
  Future<List<String>> getUserCategories() async {
    try {
      final userData = await getCurrentUserData();
      if (userData != null && userData['selectedCategories'] != null) {
        return List<String>.from(userData['selectedCategories']);
      }
      return [];
    } catch (e) {
      rethrow;
    }
  }

  // Get user's profile image URL
  Future<String?> getUserProfileImageUrl() async {
    try {
      final userData = await getCurrentUserData();
      if (userData != null) {
        return userData['profileImageUrl'] as String?;
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // Get user's username
  Future<String?> getUsername() async {
    try {
      final userData = await getCurrentUserData();
      if (userData != null) {
        return userData['username'] as String?;
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }
}
