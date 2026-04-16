import 'package:dio_practice/api/api_client.dart';
import 'package:dio_practice/api/api_end_point.dart';
import 'package:dio_practice/api/model/common/api_response.dart';
import 'package:dio_practice/api/model/request/login/login_request.dart';
import 'package:dio_practice/api/model/response/login/login_response.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';


class AuthService {
  // Uses the global ApiClient singleton
  final ApiClient _client = ApiClient();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();


  //* Api Call
  Future<ApiResponse<LoginResponse>> login(LoginRequest request) {
    return _client.request<LoginResponse>(
      url: ApiEndPoint.login,
      method: HttpMethod.post,
      data: request.toJson(),
      isAuth: true,
      fromJson: (json) => LoginResponse.fromJson(json),
    );
  }

  //Google Sign-in
  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      return await _firebaseAuth.signInWithCredential(credential);
    } catch (e) {
      rethrow;
    }
  }

  //Facebook login
  Future<UserCredential?> signInWithFacebook() async {
    try {
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      // 👇 Add this to see exact status
      print('Facebook Login Status: ${result.status}');
      print('Facebook Login Message: ${result.message}');

      if (result.status != LoginStatus.success) return null;

      print('Access Token: ${result.accessToken?.tokenString}');

      final OAuthCredential credential =
      FacebookAuthProvider.credential(result.accessToken!.tokenString);

      return await _firebaseAuth.signInWithCredential(credential);
    } catch (e) {
      print('Facebook Sign-In Error: $e');
      rethrow;
    }
  }
  // Sign Out
  Future<void> signOutGoogle() async {
    await _googleSignIn.signOut();
    await FacebookAuth.instance.logOut();
    await _firebaseAuth.signOut();

  }

  //Check session directly from Firebase
  User? get currentUser => _firebaseAuth.currentUser;

  // Listen to auth state changes
  // Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();
}
