import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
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
      "nome": prefs.getString("nameUser") ?? "",
      "email": prefs.getString("emailUser") ?? "",
      "phone": prefs.getString("telefoneUser") ?? "",
      "endereco": prefs.getString("enderecoUser") ?? "",
    };

    setState(() {
      loading = false;
    });
  }

  String get primeiraLetraNome {
    final nome = userData["nome"]?.trim() ?? "";
    if (nome.isEmpty) return "?";
    return nome[0].toUpperCase();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushNamedAndRemoveUntil(context, '/loginPage', (route) => false);
  }

  // ===================== PROFILE CARD =====================
  Widget profileCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.10),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: CircleAvatar(
              radius: 56,
              backgroundColor: const Color(0Xff1E63C1),
              child: Text(
                primeiraLetraNome,
                style: const TextStyle(
                  fontSize: 46,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            userData["nome"]?.isNotEmpty == true
                ? userData["nome"]!
                : "Usuário",
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            userData["email"]?.isNotEmpty == true
                ? userData["email"]!
                : "email@exemplo.com",
            style: const TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 26),
          const Divider(thickness: 1.2),
          const SizedBox(height: 18),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              _ResumeItem(title: "0", subtitle: "Favoritos", color: Colors.red),
              _ResumeItem(title: "0", subtitle: "Carrinho", color: Colors.blue),
              _ResumeItem(
                title: "R\$ 0",
                subtitle: "Economia",
                color: Colors.green,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ===================== MENU CARD =====================
  Widget menuCard() {
    return Container(
      margin: const EdgeInsets.only(top: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          menuItem(Icons.favorite_border, "Favoritos", Colors.red, null),
          divider(),
          menuItem(Icons.trending_down, "Economia Acumulada", Colors.green,null),
          divider(),
          menuItem(Icons.history, "Histórico", Colors.orange, null),
          divider(),
          menuItem(
            Icons.settings,
            "Configurações",
            Colors.grey.shade700,
            "/configurePage",
          ),
        ],
      ),
    );
  }

  Widget menuItem(IconData icon, String title, Color color, String? routeName) {
    return Theme(
      data: Theme.of(context).copyWith(
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
        leading: Icon(icon, color: color, size: 28),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.chevron_right, size: 26),
        onTap: () {
          if (routeName != null && routeName.isNotEmpty) {
          Navigator.pushNamed(context, routeName);
        }
        },
      ),
    );
  }

  Widget divider() => const Divider(height: 1.2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFFbf6f0),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  profileCard(),
                  menuCard(),
                  const SizedBox(height: 30),
                ],
              ),
            ),
    );
  }
}

// ===================== RESUME ITEM =====================
class _ResumeItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;

  const _ResumeItem({
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
