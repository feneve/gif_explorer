import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract interface class IThemePreferenceService {
  Future<bool?> loadIsDarkMode();
  Future<void> saveIsDarkMode(bool isDark);
}

class ThemePreferenceService implements IThemePreferenceService {
  ThemePreferenceService({
    required FirebaseAuth auth,
    required FirebaseFirestore firestore,
  })  : _auth = auth,
        _firestore = firestore;

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> get _themeDocument {
    final user = _auth.currentUser;

    if (user == null) {
      throw StateError('Não há um usuário autenticado no Firebase.');
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('preferences')
        .doc('theme');
  }

  @override
  Future<bool?> loadIsDarkMode() async {
    final document = await _themeDocument.get();
    final isDark = document.data()?['isDarkMode'];

    return isDark is bool ? isDark : null;
  }

  @override
  Future<void> saveIsDarkMode(bool isDark) async {
    await _themeDocument.set(
      {'isDarkMode': isDark},
      SetOptions(merge: true),
    );
  }
}