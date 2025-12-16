import 'package:flutter/material.dart';
import 'package:ofertoo/classes/classValidator.dart';
import 'package:ofertoo/data/saveData.dart';
import 'package:ofertoo/services/apiServices.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscurePassword = true;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8f2e8),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                const Icon(
                  Icons.shopping_cart_outlined,
                  size: 70,
                  color: Color(0xFF1E63C1),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Ofertô",
                  style: TextStyle(
                    fontSize: 36,
                    color: Color(0xFF1E63C1),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  "Bem-vindo de volta!",
                  style: TextStyle(fontSize: 17, color: Colors.black54),
                ),
                const SizedBox(height: 18),
                _cardLogin(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _cardLogin(BuildContext context) {
    return Container(
      width: 330,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label("Email"),
          _emailField(),
          const SizedBox(height: 22),
          _label("Senha"),
          _passwordField(),
          const SizedBox(height: 28),
          _loginButton(context),
          const SizedBox(height: 12),
          _registerLink(context),
        ],
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6, left: 4),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
      ),
    );
  }

  Widget _emailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        filled: true,
        fillColor: const Color(0xFFF7F3ED),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      validator: Validator.email,
    );
  }

  Widget _passwordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.always,
        filled: true,
        fillColor: const Color(0xFFF7F3ED),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility_off : Icons.visibility,
            color: Colors.grey,
          ),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
      ),
      validator: (value) => Validator.password(value, minLength: 6),
    );
  }

  Widget _loginButton(context) {
  return SizedBox(
    width: double.infinity,
    height: 48,
    child: ElevatedButton(
      onPressed: () async {
        if (_formKey.currentState!.validate()) {
          try {
            final loginResponse = await ApiService.login(
              _emailController.text.trim(),
              _passwordController.text.trim(),
            );

            // 👉 Decide a tela baseado no tipo
            if (loginResponse.tipo == "USER") {
              await SaveData.saveLoginUser(loginResponse.id, loginResponse.nome, loginResponse.email, loginResponse.telefone, loginResponse.endereco, loginResponse.tipo);
              Navigator.pushReplacementNamed(context, '/navegator');
            } else if (loginResponse.tipo == "STORE") {
              await SaveData.saveLoginStore(loginResponse.id, loginResponse.nome, loginResponse.email, loginResponse.cnpj ?? "", loginResponse.endereco, loginResponse.horario ?? "", loginResponse.tipo);
              Navigator.pushReplacementNamed(context, '/storePage');
            }
          } catch (e) {
            _showError("Email ou senha inválidos");
          }
        }
      },
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: EdgeInsets.zero,
      ),
      child: Ink(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E63C1), Color(0xFFD5437F)],
          ),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        child: const Center(
          child: Text(
            "Entrar",
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ),
      ),
    ),
  );
}


  void _showError(String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Colors.redAccent,
    ),
  );
}

  Widget _registerLink(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Não tem conta? ', style: TextStyle(color: Colors.black87)),
        TextButton(
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/registerPage');
          },
          child: const Text(
            'Criar conta',
            style: TextStyle(
              color: Color(0xFF1E63C1),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
