import 'package:flutter/material.dart';
import 'package:ofertoo/pages/LoginPage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConfiguracoesPage extends StatefulWidget {
  const ConfiguracoesPage({super.key});

  @override
  State<ConfiguracoesPage> createState() => _ConfiguracoesPageState();
}

class _ConfiguracoesPageState extends State<ConfiguracoesPage> {
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController telefoneController = TextEditingController();
  final TextEditingController enderecoController = TextEditingController();

  bool modoEscuro = false;
  bool notificacoes = true;

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  Future<void> carregarDados() async {
    final prefs = await SharedPreferences.getInstance();

    nomeController.text = prefs.getString("nameUser") ?? "";
    emailController.text = prefs.getString("emailUser") ?? "";
    telefoneController.text = prefs.getString("telefoneUser") ?? "";
    enderecoController.text = prefs.getString("enderecoUser") ?? "";

    setState(() {});
  }

  Future<void> salvarDados() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("nameUser", nomeController.text);
    await prefs.setString("telefoneUser", telefoneController.text);
    await prefs.setString("emailUser", emailController.text);
    await prefs.setString("enderecoUser", enderecoController.text);
    await prefs.setBool("modoEscuro", modoEscuro);
    await prefs.setBool("notificacoes", notificacoes);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFFbf6f0),
      appBar: AppBar(
        backgroundColor: const Color(0Xff1E63C1),
        elevation: 6,
        title: const Text(
          "Configurações",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 26),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            dadosPessoaisCard(),
            const SizedBox(height: 30),
            preferenciasCard(),
            const SizedBox(height: 30),
            logoutContainer(),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  // ===================== DADOS PESSOAIS =====================
  Widget dadosPessoaisCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(width: 1, color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.person_outline, color: Color(0Xff1E63C1), size: 30),
              SizedBox(width: 10),
              Text(
                "Dados Pessoais",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            "Atualize suas informações",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 24),

          // Nome
          const Text(
            "Nome",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          inputField(nomeController, "Digite seu nome"),

          const SizedBox(height: 24),

          // Telefone
          const Text(
            "Telefone",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          inputField(telefoneController, "(00) 00000-0000"),

          const SizedBox(height: 24),

          const Text(
            "Email",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          inputField(emailController, "Digite seu email"),

          const SizedBox(height: 24),

          const Text(
            "Endereço",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          inputField(enderecoController, "Digite seu endereço"),
        ],
      ),
    );
  }

  // ===================== PREFERÊNCIAS =====================
  Widget preferenciasCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(width: 1, color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(
                Icons.dark_mode_outlined,
                color: Color(0Xff1E63C1),
                size: 28,
              ),
              SizedBox(width: 10),
              Text(
                "Preferências",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 24),

          switchItem(
            title: "Modo Escuro",
            subtitle: "Ativar tema escuro",
            value: modoEscuro,
            onChanged: (value) {
              setState(() => modoEscuro = value);
              salvarDados();
            },
          ),

          const Divider(height: 30),

          switchItem(
            title: "Notificações",
            subtitle: "Receber ofertas e novidades",
            value: notificacoes,
            onChanged: (value) {
              setState(() => notificacoes = value);
              salvarDados();
            },
          ),
        ],
      ),
    );
  }

  Widget logoutContainer() {
    return GestureDetector(
      onTap: () async {
        bool? confirmar = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Confirmação"),
            content: const Text("Tem certeza que deseja sair da conta?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text("Não"),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text("Sim"),
              ),
            ],
          ),
        );

        if (confirmar == true) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.clear(); // Limpa todos os dados

          // Redireciona para a tela de login
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const LoginPage()),
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: const Color(0XFFE53935),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Text(
            "Sair da Conta",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // ===================== COMPONENTES =====================
  Widget inputField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      onChanged: (_) {},
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.w400,
        ),
        filled: true,
        fillColor: const Color(0XFFF7F1E8),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0Xff1E63C1), width: 2),
        ),
      ),
    );
  }

  Widget switchItem({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: Colors.grey)),
          ],
        ),
        Switch(
          value: value,
          activeThumbColor: const Color(0Xff1E63C1),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
