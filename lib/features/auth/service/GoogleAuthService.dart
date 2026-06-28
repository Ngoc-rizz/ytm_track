import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:ytm_tracker/core/constants/api_constants.dart';

class GoogleAuthService {
  final _googleSignIn = GoogleSignIn(
    serverClientId: ApiConstants.googleServerClientId,
  );

  Future<String?> signInAndGetAppToken() async {
    try {
      final account = await _googleSignIn.signIn();

      if (account == null) return null;

      final auth = await account.authentication;
      final idToken = auth.idToken;
      print("idToken $idToken");

      if (idToken == null) return null;

      final rp = await http.post(
        Uri.parse('${ApiConstants.baseUrl}/api/Auth/google-login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({"idToken": idToken}),
      );

      if (rp.statusCode != 200) return null;

      final data = jsonDecode(rp.body);
      return data['token'] as String?;
    } catch (e) {
      return null;
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
  }
}

