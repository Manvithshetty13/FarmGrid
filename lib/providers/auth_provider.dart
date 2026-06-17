import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  
  User? _user;
  UserModel? _userProfile;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  UserModel? get userProfile => _userProfile;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;
  bool get isFarmer => _userProfile?.role == 'Farmer';
  bool get isBuyer => _userProfile?.role == 'Buyer';

  AuthProvider() {
    _init();
  }

  void _init() {
    _authService.authStateChanges.listen((User? user) {
      _user = user;
      if (user != null) {
        _loadUserProfile(user.uid);
      } else {
        _userProfile = null;
      }
      notifyListeners();
    });
  }

  Future<void> _loadUserProfile(String uid) async {
    try {
      _userProfile = await _authService.getUserProfile(uid);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<bool> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (result?.user != null) {
        _user = result!.user;
        await _loadUserProfile(_user!.uid);
        _setLoading(false);
        return true;
      }
      _setLoading(false);
      return false;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  Future<bool> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String role,
    required String farmName,
    required String language,
    required UserLocation location,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (result?.user != null) {
        await _authService.createUserProfile(
          uid: result!.user!.uid,
          name: name,
          email: email,
          phone: phone,
          role: role,
          farmName: farmName,
          language: language,
          location: location,
        );
        
        _user = result.user;
        await _loadUserProfile(_user!.uid);
        _setLoading(false);
        return true;
      }
      _setLoading(false);
      return false;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.signInWithGoogle();
      
      if (result?.user != null) {
        _user = result!.user;
        
        // Check if user profile exists, if not create one
        _userProfile = await _authService.getUserProfile(_user!.uid);
        if (_userProfile == null) {
          // Create default profile for Google sign-in users
          await _authService.createUserProfile(
            uid: _user!.uid,
            name: _user!.displayName ?? '',
            email: _user!.email ?? '',
            phone: _user!.phoneNumber ?? '',
            role: 'Buyer', // Default role
            farmName: '',
            language: 'en',
            location: UserLocation(address: '', lat: 0.0, lng: 0.0),
          );
        }
        
        await _loadUserProfile(_user!.uid);
        _setLoading(false);
        return true;
      }
      _setLoading(false);
      return false;
    } catch (e) {
      _error = e.toString();
      _setLoading(false);
      return false;
    }
  }

  Future<void> signOut() async {
    _setLoading(true);
    try {
      await _authService.signOut();
      _user = null;
      _userProfile = null;
      _clearError();
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
    notifyListeners();
  }

  Future<void> sendPasswordResetEmail(String email) async {
    _setLoading(true);
    _clearError();

    try {
      await _authService.sendPasswordResetEmail(email);
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
    notifyListeners();
  }

  Future<void> updateUserProfile(UserModel updatedProfile) async {
    _setLoading(true);
    _clearError();

    try {
      await _authService.updateUserProfile(_user!.uid, updatedProfile);
      _userProfile = updatedProfile;
    } catch (e) {
      _error = e.toString();
    }
    _setLoading(false);
    notifyListeners();
  }

  Future<UserModel?> getUserProfile() async {
    final user = _authService.currentUser;
    if (user == null) return null;
    _userProfile = await _authService.getUserProfile(user.uid);
    return _userProfile;
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }
}
