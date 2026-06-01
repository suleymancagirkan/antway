import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String? phone;
  final String? birthDate;
  final String? gender;
  final int level;
  final int xp;
  final int coins;
  final int gems;
  final DateTime? lastLogin;
  final Map<String, dynamic>? settings;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    this.phone,
    this.birthDate,
    this.gender,
    this.level = 1,
    this.xp = 0,
    this.coins = 0,
    this.gems = 0,
    this.lastLogin,
    this.settings,
  });

  factory UserModel.fromMap(Map<String, dynamic> data, String id) {
    return UserModel(
      uid: id,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phone: data['phone'],
      birthDate: data['birthDate'],
      gender: data['gender'],
      level: data['level'] ?? 1,
      xp: data['xp'] ?? 0,
      coins: data['coins'] ?? 0,
      gems: data['gems'] ?? 0,
      lastLogin: data['lastLogin'] != null ? (data['lastLogin'] as Timestamp).toDate() : null,
      settings: data['settings'] is Map ? Map<String, dynamic>.from(data['settings']) : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'birthDate': birthDate,
      'gender': gender,
      'level': level,
      'xp': xp,
      'coins': coins,
      'gems': gems,
      'lastLogin': lastLogin != null ? Timestamp.fromDate(lastLogin!) : FieldValue.serverTimestamp(),
      'settings': settings,
    };
  }
}
