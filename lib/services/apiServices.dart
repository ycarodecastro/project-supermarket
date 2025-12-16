import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ofertoo/classes/classOffers.dart';
import 'package:ofertoo/classes/classStore.dart';
import 'package:ofertoo/classes/classUserProfile.dart';
import 'package:ofertoo/classes/classUsers.dart';

class ApiService {
  // Coloque a URL pública do Render
  static const String baseUrl = "https://project-1-wijh.onrender.com";

  // Função futura que recebe da api o json;
  static Future<List<Offers>> fetchOfertas() async {
    final response = await http.get(
      Uri.parse("$baseUrl/offers"),
    ); // Pega a informação dessa rota - GET

    // Se a resposta for bem sucessida
    if (response.statusCode == 200) {
      List jsonData = json.decode(response.body);
      return jsonData.map((e) => Offers.fromJson(e)).toList();
    } else {
      throw Exception("Falha ao carregar ofertas");
    }
  }

  // Função POST para criar nova oferta
  static Future<Offers> createOferta(
    String nome,
    String descricao,
    double precoAtual,
    double precoAntigo,
    int estoque,
    String? imagem,
    String loja,
    String categoria,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/offers/create'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "nome": nome,
        "descricao": descricao,
        "precoAtual": precoAtual,
        "precoAntigo": precoAntigo,
        "estoque": estoque,
        "image": imagem ?? "",
        "loja": loja,
        "categoria": categoria,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Offers.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Falha ao criar oferta');
    }
  }

  static Future<Users> createUser(UserProfile user) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register/userProfile'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Users.fromJson(jsonDecode(response.body));
    } else {
      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");
      throw Exception('Erro ao criar usuario');
    }
  }

  // Função POST para criar nova oferta
  static Future<Users> createStore(Store store) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register/store'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(store.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Users.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Falha ao criar oferta');
    }
  }

  static Future<Users> login(String email, String senha) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        "email": email,
        "senha": senha,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print(data);
      return Users.fromJson(data);
    } else {
      // **BLOCO DE CÓDIGO MODIFICADO PARA CAPTURAR O ERRO 422**

      String errorMessage = "Login falhou. Código: ${response.statusCode}";

      // Lançamos a exceção para o usuário
      throw Exception(errorMessage);
    }
  }
}
