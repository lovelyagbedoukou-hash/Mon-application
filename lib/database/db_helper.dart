import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

// Classe qui gère toutes les opérations de la base de données
class DbHelper {

  // Méthode pour enregistrer un nouvel utilisateur après inscription
  static Future<void> insertUser(String username, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> users = prefs.getStringList('users') ?? [];
    Map<String, String> newUser = {
      'username': username,
      'email': email,
      'password': password,
    };
    users.add(jsonEncode(newUser));
    await prefs.setStringList('users', users);
  }

  // Méthode pour vérifier les identifiants de connexion
  static Future<Map<String, dynamic>?> loginUser(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> users = prefs.getStringList('users') ?? [];
    for (String userStr in users) {
      Map<String, dynamic> user = jsonDecode(userStr);
      if (user['email'] == email && user['password'] == password) {
        return user;
      }
    }
    return null;
  }

  // Méthode pour récupérer la liste des étudiants préenregistrés
  static Future<List<Map<String, dynamic>>> getEtudiants() async {
    return [
      {'nom': 'AGBEDOUKOU lovely', 'telephone': '+229 01 95 98 76', 'email': 'lovely.b@example.com'},
      {'nom': 'SOSSOU Junior', 'telephone': '+229 01 40 11 22', 'email': 'junior.m@example.com'},
      {'nom': 'ASSOU Jean', 'telephone': '+229 01 65 55 44', 'email': 'jean.p@example.com'},
      {'nom': ' VIKOU Charlotte ', 'telephone': '+229 01 31 88 99', 'email': 'charlotte.l@example.com'},
      {'nom': ' SOSSA Thomas ', 'telephone': '+229 01 48 99 00', 'email': 'thomas.d@example.com'},
    ];
  }
}