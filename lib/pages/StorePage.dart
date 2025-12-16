import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorePage extends StatefulWidget {
  const StorePage({super.key});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> {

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
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFF3F5F8),
      appBar: AppBar(
        backgroundColor: const Color(0XFF1E63C1),
        elevation: 4,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text(
          "Painel do Lojista",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/storeProfilePage');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            _buildMetricsGrid(),
            const SizedBox(height: 20),
            _buildQuickActions(context),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // MÉTRICAS COM GRADIENTE
  Widget _buildMetricsGrid() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.1,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _buildMetricCard(
          title: "Produtos",
          value: "0",
          subtitle: "Total cadastrados",
          icon: Icons.inventory_2_outlined,
          gradient: const LinearGradient(
            colors: [Color(0xFF6EB0FF), Color(0xFF3D91FF)], // azul vivo
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        _buildMetricCard(
          title: "Visualizações",
          value: "0",
          subtitle: "Este mês",
          icon: Icons.visibility_outlined,
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFF8C94),
              Color(0xFFFF5E6B),
            ], // rosa/vermelho vibrante
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        _buildMetricCard(
          title: "Favoritos",
          value: "0",
          subtitle: "Produtos salvos",
          icon: Icons.favorite_border,
          gradient: const LinearGradient(
            colors: [
              Color(0xFF4BE1A1),
              Color(0xFF1FC6B8),
            ], // verde/azulado vivo
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        _buildMetricCard(
          title: "Avaliação",
          value: "0.0",
          subtitle: "★ de 5.0",
          icon: Icons.trending_up_outlined,
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFFC85C),
              Color(0xFFFFA726),
            ], // amarelo/laranja vibrante
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ],
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Gradient gradient,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Icon(icon, color: Colors.white, size: 28),
            ],
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 13, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // AÇÕES RÁPIDAS COM ESTILO MODERNO
  Widget _buildQuickActions(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            "Ações Rápidas",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Gerencie sua loja facilmente",
            style: TextStyle(color: Colors.black54, fontSize: 14),
          ),
          const SizedBox(height: 16),

          // Botão principal
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E63C1),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/addProductPage');
              },
              child: const Text(
                "+ Adicionar Produto",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Duas ações lado a lado
          Row(
            children: [
              Expanded(
                child: _quickActionTile(
                  icon: Icons.list_alt_rounded,
                  label: "Meus Produtos",
                  onTap: () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _quickActionTile(
                  icon: Icons.bar_chart_rounded,
                  label: "Estatísticas",
                  onTap: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickActionTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFE3F2FD),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: Colors.blue.shade700),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
