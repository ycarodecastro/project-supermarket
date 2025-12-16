import 'package:shared_preferences/shared_preferences.dart';

class SaveData {
  // Salva dados de usuário normal
  static Future<void> saveLoginUser(
    int userId,
    String nameUser,
    String emailUser,
    String? telefoneUser,
    String? enderecoUser,
    String tipo, // "user"
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setInt('userId', userId);
    await prefs.setString('nameUser', nameUser);
    await prefs.setString('emailUser', emailUser);
    await prefs.setString('telefoneUser', telefoneUser ?? "");
    await prefs.setString('enderecoUser', enderecoUser ?? "");
    await prefs.setString('tipo', tipo);
  }

  // Salva dados de loja
  static Future<void> saveLoginStore(
    int storeId,
    String nameStore,
    String emailStore,
    String cnpjStore,
    String? enderecoStore,
    String? horarioStore,
    String tipo, // "store"
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setInt('userId', storeId);
    await prefs.setString('nameStore', nameStore);
    await prefs.setString('emailStore', emailStore);
    await prefs.setString('cnpjStore', cnpjStore);
    await prefs.setString('enderecoStore', enderecoStore ?? "");
    await prefs.setString('horarioStore', horarioStore ?? "");
    await prefs.setString('tipo', tipo);
  }
}
