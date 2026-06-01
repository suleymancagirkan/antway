import 'dart:async';
import 'package:antway/models/UserModel.dart';
import 'package:antway/services/AuthService.dart';
import 'package:antway/services/FirestoreService.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class ProfileService extends ChangeNotifier {
  final AuthService _auth = AuthService();
  final FirestoreService _firestore = FirestoreService();
  
  UserModel? _userModel;
  StreamSubscription<UserModel?>? _userSubscription;

  ProfileService() {
    _auth.authStateChanges.listen((User? firebaseUser) {
      if (firebaseUser != null) {
        _startUserSync(firebaseUser.uid);
      } else {
        _stopUserSync();
      }
    });
  }

  UserModel? get user => _userModel;
  bool get isLoggedIn => _userModel != null;
  
  int get coins => _userModel?.coins ?? 0;
  int get gems => _userModel?.gems ?? 0;
  int get xp => _userModel?.xp ?? 0;
  int get level => _userModel?.level ?? 1;
  String get fullName => _userModel?.name ?? "Misafir Karınca";
  String get email => _userModel?.email ?? "";
  String get phone => _userModel?.phone ?? "";
  String get birthDate => _userModel?.birthDate ?? "";
  String get gender => _userModel?.gender ?? "";
  
  double get levelProgress => (xp % 1000) / 1000.0;

  void _startUserSync(String uid) {
    _userSubscription?.cancel();
    _userSubscription = _firestore.streamUserData(uid).listen((userData) {
      _userModel = userData;
      notifyListeners();
    });
  }

  void _stopUserSync() {
    _userSubscription?.cancel();
    _userModel = null;
    notifyListeners();
  }

  // Veri Güncelleme
  Future<void> updateField(String field, dynamic value) async {
    if (_userModel == null) return;
    final updatedData = _userModel!.toMap();
    updatedData[field] = value;
    await _firestore.saveUserData(UserModel.fromMap(updatedData, _userModel!.uid));
  }

  // Kolaylık için özel metodlar
  void updateFullName(String name) => updateField('name', name);
  void updateEmail(String email) => updateField('email', email);
  void updatePhone(String phone) => updateField('phone', phone);
  void updateBirthDate(String date) => updateField('birthDate', date);
  void updateGender(String gender) => updateField('gender', gender);

  // Ayarlar Güncelleme
  Future<void> updateSetting(String key, dynamic value) async {
    if (_userModel == null) return;
    Map<String, dynamic> currentSettings = Map<String, dynamic>.from(_userModel!.settings ?? {});
    currentSettings[key] = value;
    await updateField('settings', currentSettings);
  }

  dynamic getSetting(String key, dynamic defaultValue) {
    return _userModel?.settings?[key] ?? defaultValue;
  }

  /// Ödülleri ekler ve eğer seviye atlandıysa [true] döner.
  Future<bool> addRewards(int xpAmount, int coinAmount) async {
    if (_userModel == null) return false;
    
    int oldLevel = level;
    int newXp = xp + xpAmount;
    int newLevel = (newXp / 1000).floor() + 1;
    
    // Firestore güncellemeleri
    await updateField('xp', newXp);
    await updateField('level', newLevel);
    await updateField('coins', coins + coinAmount);
    
    // Değerlerin yerel olarak da hemen yansımasını istiyorsak (Stream beklemek istemiyorsak)
    // Ancak StreamSubscription zaten bunu halledecektir.
    
    return newLevel > oldLevel;
  }

  Future<String?> signUp({required String name, required String email, required String password}) async {
    try {
      UserCredential? credential = await _auth.signUp(email, password);
      if (credential != null && credential.user != null) {
        UserModel newUser = UserModel(
          uid: credential.user!.uid,
          name: name,
          email: email,
          xp: 0,
          level: 1,
          coins: 500,
          gems: 10,
        );
        await _firestore.saveUserData(newUser);
        return null;
      }
      return "Kayıt başarısız.";
    } catch (e) { return e.toString(); }
  }

  Future<String?> signIn(String email, String password) async {
    try {
      UserCredential? credential = await _auth.signIn(email, password);
      return credential == null ? "Giriş başarısız." : null;
    } catch (e) { return e.toString(); }
  }

  Future<void> signOut() async => await _auth.signOut();
}
