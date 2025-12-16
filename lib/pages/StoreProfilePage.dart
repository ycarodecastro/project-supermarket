import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StoreProfilePage extends StatefulWidget {
  const StoreProfilePage({super.key});

  @override
  State<StoreProfilePage> createState() => _StoreProfilePageState();
}

class _StoreProfilePageState extends State<StoreProfilePage> {
  Map<String, String> userData = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();
    carregarUser();
  }

  Future<void> carregarUser() async {
    final prefs = await SharedPreferences.getInstance();

    userData = {
      "nome": prefs.getString("nameStore") ?? "",
      "email": prefs.getString("emailStore") ?? "",
      "endereco": prefs.getString("enderecoStore") ?? "",
      "horario": prefs.getString("horarioStore") ?? "",
      "cnpj": prefs.getString("cnpjStore") ?? "",
      "phone": prefs.getString("phoneStore") ?? "",
    };

    setState(() {
      loading = false;
    });
  }

  // ================= LOGOUT =================
  void showLogoutDialog() async {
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
      Navigator.of(context).pushReplacementNamed('/loginPage');
    }
  }

  // ================= COMPONENTES =================
  Widget buildTile({
    required IconData icon,
    required String label,
    required String? value,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5FAFF),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(width: 1, color: Colors.grey.shade400),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(10),
            child: Icon(icon, size: 28, color: const Color(0Xff1E63C1)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value?.isNotEmpty == true ? value! : "Não adicionado",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget logoutContainer() {
    return GestureDetector(
      onTap: showLogoutDialog,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 80),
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

  // ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5F8),
      appBar: AppBar(
        backgroundColor: const Color(0Xff1E63C1),
        centerTitle: true,
        title: const Text(
          "Perfil da Loja",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pushReplacementNamed(context, "/storePage"),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 55,
                      backgroundColor: const Color(0Xff1E63C1),
                      child: const Icon(
                        Icons.storefront,
                        size: 55,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  buildTile(
                    icon: Icons.person,
                    label: "Estabelecimento",
                    value: userData["nome"],
                  ),
                  buildTile(
                    icon: Icons.email,
                    label: "Email",
                    value: userData["email"],
                  ),
                  if (userData["phone"] != null && userData["phone"]!.isNotEmpty)
                    buildTile(
                      icon: Icons.phone,
                      label: "Telefone",
                      value: userData["phone"],
                    ),
                  buildTile(
                    icon: Icons.badge,
                    label: "CNPJ",
                    value: userData["cnpj"],
                  ),
                  buildTile(
                    icon: Icons.home,
                    label: "Endereço",
                    value: userData["endereco"],
                  ),
                  if (userData["horario"] != null && userData["horario"]!.isNotEmpty)
                    buildTile(
                      icon: Icons.access_time,
                      label: "Horário",
                      value: userData["horario"],
                    ),
                  const SizedBox(height: 30),
                  logoutContainer(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }
}
