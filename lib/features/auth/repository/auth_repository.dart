import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  AuthRepository({FirebaseAuth? firebaseAuth})
    : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  Stream<User?> get user => _firebaseAuth.authStateChanges();

  Future<User?> signInWithGoogle() async {
    try {
      print('AuthRepository: Google ile giriş başlatılıyor...');
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        print('AuthRepository: Google girişi iptal edildi.');
        return null;
      }
      print('AuthRepository: Google kullanıcısı alındı: ${googleUser.email}');
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      print('AuthRepository: Google kimlik doğrulama alındı.');
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      print('AuthRepository: Firebase kimlik bilgileri oluşturuldu.');
      final userCredential = await _firebaseAuth.signInWithCredential(
        credential,
      );
      print(
        'AuthRepository: Firebase ile giriş başarılı: ${userCredential.user?.email}',
      );
      return userCredential.user;
    } catch (e) {
      print('AuthRepository: Google ile giriş hatası: $e');
      return null;
    }
  }

  Future<User?> signIn(String email, String password) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential.user;
  }

  Future<User?> register(String fullName, String email, String password) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await credential.user?.updateDisplayName(fullName);
    return credential.user;
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _firebaseAuth.signOut();
  }
}
