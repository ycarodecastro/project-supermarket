import 'package:flutter/material.dart';
import 'package:ofertoo/classes/classStore.dart';
import 'package:ofertoo/classes/classUserProfile.dart';
import 'package:ofertoo/services/apiServices.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  bool obscurePassword = true;
  bool obscureConfirm = true;

  // FormKeys
  final _userFormKey = GlobalKey<FormState>();
  final _storeFormKey = GlobalKey<FormState>();

  // User Controllers
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _userEmailController = TextEditingController();
  final TextEditingController _userPhoneController = TextEditingController();
  final TextEditingController _userPasswordController = TextEditingController();
  final TextEditingController _userConfirmController = TextEditingController();
  final TextEditingController _userEnderecoController = TextEditingController();

  // Store Controllers
  final TextEditingController _storeNameController = TextEditingController();
  final TextEditingController _storeEmailController = TextEditingController();
  final TextEditingController _storeCNPJController = TextEditingController();
  final TextEditingController _storePasswordController =
      TextEditingController();
  final TextEditingController _storeConfirmController = TextEditingController();
  final TextEditingController _storeEnderecoController =
      TextEditingController();
  final TextEditingController _storeHorarioController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    _userNameController.dispose();
    _userEmailController.dispose();
    _userPhoneController.dispose();
    _userPasswordController.dispose();
    _userConfirmController.dispose();
    _userEnderecoController.dispose();
    _storeNameController.dispose();
    _storeEmailController.dispose();
    _storeCNPJController.dispose();
    _storePasswordController.dispose();
    _storeConfirmController.dispose();
    _storeEnderecoController.dispose();
    _storeHorarioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 248, 237, 221),
              Color.fromARGB(255, 253, 253, 253),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 70),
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
                  letterSpacing: 1,
                  shadows: [
                    Shadow(
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      color: Colors.black12,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Crie sua conta',
                style: TextStyle(fontSize: 17, color: Colors.black54),
              ),
              const SizedBox(height: 18),
              _cardContainer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cardContainer() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.12),
            blurRadius: 18,
            spreadRadius: 2,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _tabs(),
          const SizedBox(height: 30),
          _tabController.index == 0
              ? Form(key: _userFormKey, child: _userForm())
              : Form(key: _storeFormKey, child: _storeForm()),
        ],
      ),
    );
  }

  Widget _tabs() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFFF4F0EB),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TabBar(
        controller: _tabController,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: const EdgeInsets.symmetric(
          vertical: 4,
          horizontal: 10,
        ),
        indicator: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        labelColor: Colors.black,
        unselectedLabelColor: Colors.grey,
        tabs: const [
          Tab(icon: Icon(Icons.person_outline), text: "Usuário"),
          Tab(icon: Icon(Icons.store_outlined), text: "Loja"),
        ],
      ),
    );
  }

  // ---------------------- Usuário ----------------------
  Widget _userForm() {
    return Column(
      children: [
        _textFormField(
          "Nome completo",
          _userNameController,
          validator: (v) => v == null || v.isEmpty ? "Informe o nome" : null,
        ),
        const SizedBox(height: 15),
        _textFormField(
          "Email",
          _userEmailController,
          validator: (v) =>
              v == null || !v.contains("@") ? "Email inválido" : null,
        ),
        const SizedBox(height: 15),
        _textFormField(
          "Telefone (opcional)",
          _userPhoneController,
          keyboard: TextInputType.phone,
        ),
        const SizedBox(height: 15),
        _textFormField("Endereço (opcional)", _userEnderecoController),
        const SizedBox(height: 15),
        _passwordFormField(
          "Senha",
          _userPasswordController,
          obscurePassword,
          () => setState(() => obscurePassword = !obscurePassword),
          validator: (v) =>
              v == null || v.length < 6 ? "Mínimo 6 caracteres" : null,
        ),
        const SizedBox(height: 15),
        _passwordFormField(
          "Confirmar senha",
          _userConfirmController,
          obscureConfirm,
          () => setState(() => obscureConfirm = !obscureConfirm),
          validator: (v) =>
              v != _userPasswordController.text ? "Senhas não coincidem" : null,
        ),
        const SizedBox(height: 28),
        _registerButton("user"),
        const SizedBox(height: 8),
        _loginLink(),
      ],
    );
  }

  // ---------------------- Loja ----------------------
  Widget _storeForm() {
    return Column(
      children: [
        _textFormField(
          "Nome da loja",
          _storeNameController,
          validator: (v) =>
              v == null || v.isEmpty ? "Informe o nome da loja" : null,
        ),
        const SizedBox(height: 15),
        _textFormField(
          "Email comercial",
          _storeEmailController,
          validator: (v) =>
              v == null || !v.contains("@") ? "Email inválido" : null,
        ),
        const SizedBox(height: 15),
        _textFormField(
          "Endereço",
          _storeEnderecoController,
          validator: (v) =>
              v == null || v.isEmpty ? "Informe o endereço" : null,
        ),
        const SizedBox(height: 15),
        _textFormField(
          "Horário",
          _storeHorarioController,
          validator: (v) => v == null || v.isEmpty ? "Informe o horário" : null,
        ),
        const SizedBox(height: 15),
        _textFormField(
          "CNPJ",
          _storeCNPJController,
          validator: (v) => v == null || v.isEmpty ? "Informe o CNPJ" : null,
        ),
        const SizedBox(height: 15),
        _passwordFormField(
          "Senha",
          _storePasswordController,
          obscurePassword,
          () => setState(() => obscurePassword = !obscurePassword),
          validator: (v) =>
              v == null || v.length < 6 ? "Mínimo 6 caracteres" : null,
        ),
        const SizedBox(height: 15),
        _passwordFormField(
          "Confirmar senha",
          _storeConfirmController,
          obscureConfirm,
          () => setState(() => obscureConfirm = !obscureConfirm),
          validator: (v) => v != _storePasswordController.text
              ? "Senhas não coincidem"
              : null,
        ),
        const SizedBox(height: 28),
        _registerButton("store"),
        const SizedBox(height: 8),
        _loginLink(),
      ],
    );
  }

  // ---------------------- Campos comuns ----------------------
  Widget _textFormField(
    String label,
    TextEditingController controller, {
    TextInputType? keyboard,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      validator: validator,
      decoration: _input(label),
    );
  }

  Widget _passwordFormField(
    String label,
    TextEditingController controller,
    bool obscure,
    VoidCallback toggle, {
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      decoration: _input(label).copyWith(
        suffixIcon: IconButton(
          icon: Icon(obscure ? Icons.visibility_off : Icons.visibility),
          onPressed: toggle,
        ),
      ),
    );
  }

  InputDecoration _input(String label) {
    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      filled: true,
      fillColor: const Color(0xFFF7F3ED),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  // ---------------------- Botão Registrar ----------------------
  Widget _registerButton(String role) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
        ),
        onPressed: () async {
          final isValid = role == "user"
              ? _userFormKey.currentState!.validate()
              : _storeFormKey.currentState!.validate();

          if (!isValid) return;

          final prefs = await SharedPreferences.getInstance();

          // ===================== USUÁRIO =====================
          if (role == "user") {
            final user = UserProfile(
              name: _userNameController.text,
              email: _userEmailController.text,
              password: _userPasswordController.text,
              phone: _userPhoneController.text,
              address: _userEnderecoController.text,
            );

            try {
              await ApiService.createUser(user);
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Erro ao criar Úsuario")),
              );
              return;
            }


            // 🔐 SALVANDO DADOS DO USUÁRIO
            await prefs.setBool("isLoggedIn", true);
            await prefs.setString("nameUser", _userNameController.text);
            await prefs.setString("emailUser", _userEmailController.text);
            await prefs.setString("telefoneUser", _userPhoneController.text);
            await prefs.setString("enderecoUser", _userEnderecoController.text);
            await prefs.setString("tipo", "USER");

            Navigator.pushReplacementNamed(context, '/navegator');
          }
          // ===================== LOJA =====================
          else {
            final store = Store(
              name: _storeNameController.text,
              email: _storeEmailController.text,
              password: _storePasswordController.text,
              cnpj: _storeCNPJController.text,
              address: _storeEnderecoController.text.isEmpty
                  ? "Não informado"
                  : _storeEnderecoController.text,
              time: _storeHorarioController.text.isEmpty
                  ? "Não informado"
                  : _storeHorarioController.text,
            );

            try {
              await ApiService.createStore(store);
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Erro ao criar loja")),
              );
              return;
            }

            // 🏪 SALVANDO DADOS DA LOJA
            await prefs.setString("nameStore", _storeNameController.text);
            await prefs.setString("emailStore", _storeEmailController.text);
            await prefs.setString(
              "enderecoStore",
              _storeEnderecoController.text,
            );
            await prefs.setString("horarioStore", _storeHorarioController.text);
            await prefs.setString("cnpjStore", _storeCNPJController.text);
            await prefs.setBool("isLoggedIn", true);
            await prefs.setString("tipo", "STORE");

            Navigator.pushReplacementNamed(context, '/storePage');
          }
        },
        child: Ink(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.blue, Colors.orange],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Center(
            child: Text(
              'Registrar',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _loginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Já tem conta?'),
        TextButton(
          onPressed: () =>
              Navigator.pushReplacementNamed(context, '/loginPage'),
          child: const Text('Fazer login'),
        ),
      ],
    );
  }
}
