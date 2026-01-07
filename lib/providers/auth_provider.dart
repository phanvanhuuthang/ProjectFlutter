import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';
import '../utils/constants.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? _user;
  UserModel? _userModel;
  bool _isLoading = false;

  User? get user => _user;
  UserModel? get userModel => _userModel;
  UserModel? get currentUser => _userModel;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _user != null;
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    _auth.authStateChanges().listen((User? user) {
      _user = user;
      if (user != null) {
        _loadUserData(user.uid);
      } else {
        _userModel = null;
      }
      notifyListeners();
    });
  }

  Future<void> _loadUserData(String userId) async {
    try {
      DocumentSnapshot doc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .get();

      if (doc.exists) {
        _userModel = UserModel.fromFirestore(doc);
      } else {
        // Create user document if it doesn't exist
        final user = _auth.currentUser;
        if (user != null) {
          // Extract name from email if displayName is not available
          String displayName = user.displayName ?? '';
          if (displayName.isEmpty && user.email != null) {
            // Use part before @ in email as name
            displayName = user.email!.split('@')[0];
          }

          _userModel = UserModel(
            id: userId,
            email: user.email ?? '',
            name: displayName,
            phone: user.phoneNumber ?? '',
            favorites: [],
            createdAt: DateTime.now(),
          );
          await _firestore
              .collection(AppConstants.usersCollection)
              .doc(userId)
              .set(_userModel!.toMap());
        }
      }
      notifyListeners();
    } catch (e) {
      print('Error loading user data: $e');
    }
  }

  Future<bool> signInWithEmail(String email, String password) async {
    try {
      _isLoading = true;
      notifyListeners();

      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      _user = credential.user;
      if (_user != null) {
        await _loadUserData(_user!.uid);
        await StorageService.saveBool(AppConstants.isLoggedInKey, true);
        await StorageService.saveString(AppConstants.userIdKey, _user!.uid);
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      print('Error signing in: $e');
      return false;
    }
  }

  Future<bool> signUpWithEmail({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      _user = credential.user;

      if (_user != null) {
        // Create user document
        final userModel = UserModel(
          id: _user!.uid,
          email: email,
          name: name,
          phone: phone,
          favorites: [],
          createdAt: DateTime.now(),
        );

        await _firestore
            .collection(AppConstants.usersCollection)
            .doc(_user!.uid)
            .set(userModel.toMap());

        _userModel = userModel;

        await StorageService.saveBool(AppConstants.isLoggedInKey, true);
        await StorageService.saveString(AppConstants.userIdKey, _user!.uid);
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      print('Error signing up: $e');
      return false;
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
      await StorageService.remove(AppConstants.isLoggedInKey);
      await StorageService.remove(AppConstants.userIdKey);
      _user = null;
      _userModel = null;
      notifyListeners();
    } catch (e) {
      print('Error signing out: $e');
    }
  }

  Future<bool> updateUserProfile({
    String? name,
    String? phone,
    String? photoUrl,
  }) async {
    try {
      if (_user == null || _userModel == null) return false;

      final updates = <String, dynamic>{};
      if (name != null && name.isNotEmpty) updates['name'] = name;
      if (phone != null && phone.isNotEmpty) updates['phone'] = phone;
      if (photoUrl != null) updates['photoUrl'] = photoUrl;

      if (updates.isEmpty) return true;

      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(_user!.uid)
          .update(updates);

      // Update local user model
      _userModel = UserModel(
        id: _userModel!.id,
        email: _userModel!.email,
        name: name ?? _userModel!.name,
        phone: phone ?? _userModel!.phone,
        photoUrl: photoUrl ?? _userModel!.photoUrl,
        favorites: _userModel!.favorites,
        createdAt: _userModel!.createdAt,
      );

      notifyListeners();
      return true;
    } catch (e) {
      print('Error updating user profile: $e');
      return false;
    }
  }

  Future<bool> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return true;
    } catch (e) {
      print('Error resetting password: $e');
      return false;
    }
  }
}
