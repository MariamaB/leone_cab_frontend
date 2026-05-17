import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:leone_cab_frontend/config/config.dart';

class AuthService {
  final String baseUrl = Config.baseUrl; // Passe das an deine URL an

  Future<bool> login(String email, String password) async {
    print('Base URL: $baseUrl');
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      // Erfolgreich - hier könntest du auch ein Token extrahieren, falls zurückgegeben

      final data = jsonDecode(response.body);
      final accessToken = data["accessToken"];

      return true;
    } else {
      // Fehler
      return false;
    }
  }
}
