import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:ofertoo/services/apiServices.dart';

// Constantes de Design Refinadas
const Color kPrimaryColor = Color(0xFF1E63C1); // Azul Principal
const Color kBackgroundColor = Color(0xFFF9F9F9); // Fundo quase branco
const Color kAccentColor = Color(0xFF28C76F); // Cor de Sucesso (Verde)
const Color kErrorColor = Color(0xFFE53935); // Cor de Erro (Vermelho)
const double kCardRadius = 16.0;

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  String? selectedCategory;

  // Variáveis de Controle (TextEditingControllers)
  // Certificando que todas as variáveis necessárias estão aqui.
  final productControllerName = TextEditingController();
  final productControllerStock = TextEditingController();
  final productControllerPriceNow = TextEditingController();
  final productControllerPriceOld = TextEditingController();
  final productControllerDescription = TextEditingController();
  final productControllerStore = TextEditingController();
  final productControllerImage =
      TextEditingController(); // Usado para exibir o nome da imagem

  final List<String> categories = [
    "Carnes",
    "Vegetais",
    "Sobremesas",
    "Bebidas",
    "Padarias",
  ];

  final Map<String, String> imageAssets = {
    "Bebida": "assets/image/bebida.jpg",
    "Carne": "assets/image/carne.jpg",
    "Padaria": "assets/image/padaria.jpg",
    "Sobremesa": "assets/image/sobremesa.jpg",
    "Vegetal": "assets/image/vegetal.jpg",
  };

  String? selectedImage; // Variável para armazenar o PATH real da imagem

  @override
  void dispose() {
    productControllerName.dispose();
    productControllerStock.dispose();
    productControllerPriceNow.dispose();
    productControllerPriceOld.dispose();
    productControllerDescription.dispose();
    productControllerStore.dispose();
    productControllerImage.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------
  // DECORAÇÕES E WIDGETS AUXILIARES
  // ---------------------------------------------------------------------

  InputDecoration customInputDecoration(String hint, {Widget? prefixIcon}) {
    return InputDecoration(
      prefixIcon: prefixIcon,
      fillColor: Colors.white,
      filled: true,
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: kPrimaryColor, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: kErrorColor, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: kErrorColor, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  Widget buildField(
    String hint,
    TextEditingController controller, {
    int maxLines = 1,
    TextInputType keyboard = TextInputType.text,
    IconData? icon,
    bool isRequired = true,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboard,
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return "Este campo é obrigatório.";
        }
        if (keyboard == TextInputType.number &&
            value != null &&
            value.isNotEmpty &&
            double.tryParse(value.replaceAll(',', '.')) == null) {
          return "Insira um número válido.";
        }
        return null;
      },
      decoration: customInputDecoration(
        hint,
        prefixIcon: icon != null
            ? Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Icon(icon, color: kPrimaryColor.withOpacity(0.7)),
              )
            : null,
      ),
    );
  }

  // Card Container Reutilizável (Design Flutuante)
  Widget _buildFieldCard({
    required String label,
    required Widget child,
    IconData? icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(kCardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              0.06,
            ), // Sombra levemente mais escura
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (icon != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Icon(icon, color: kPrimaryColor, size: 20),
                  ),
                Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }

  void _showImageSelectionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kCardRadius),
        ),
        title: const Text("Escolha uma Imagem", style: TextStyle(fontWeight: FontWeight.w600),),
        content: SizedBox(
          height: 300,
          width: double.maxFinite,
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: imageAssets.length,
            itemBuilder: (context, index) {
              final imagePath = imageAssets.values.elementAt(index);
              final imageName = imageAssets.keys.elementAt(index);
              final isSelected = imagePath == selectedImage;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedImage = imagePath;
                    productControllerImage.text = imageName;
                  });
                  Navigator.pop(context);
                },
                child: Column(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected
                                ? kPrimaryColor
                                : Colors.transparent,
                            width: 3,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: kPrimaryColor.withOpacity(0.4),
                                    blurRadius: 6,
                                  ),
                                ]
                              : null,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.asset(imagePath, fit: BoxFit.cover),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      imageName,
                      style: TextStyle(
                        fontSize: 12,
                        color: isSelected ? kPrimaryColor : Colors.black87,
                        fontWeight: FontWeight.w500
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // FUNÇÃO DE SALVAR PRODUTO
  // ---------------------------------------------------------------------

  void salvarProduto() async {
    if (!_formKey.currentState!.validate()) return;

    final nome = productControllerName.text;
    final precoAtual =
        double.tryParse(productControllerPriceNow.text.replaceAll(',', '.')) ??
        0;
    final precoAntigo =
        double.tryParse(productControllerPriceOld.text.replaceAll(',', '.')) ??
        0;
    final descricao = productControllerDescription.text;
    final estoque = int.tryParse(productControllerStock.text) ?? 0;
    final imagem = selectedImage ?? productControllerImage.text;
    final loja = productControllerStore.text;
    final categoria = selectedCategory ?? "Outros";

    try {
      await ApiService.createOferta(
        nome,
        descricao,
        precoAtual,
        precoAntigo,
        estoque,
        imagem,
        loja,
        categoria,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            "Produto salvo com sucesso!",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: kAccentColor,
        ),
      );
      Navigator.popAndPushNamed(context, "/storePage");
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Erro ao salvar: $e"),
          backgroundColor: kErrorColor,
        ),
      );
    }
  }

  // ---------------------------------------------------------------------
  // BUILD PRINCIPAL
  // ---------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Nova Oferta",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Nome do Produto
              _buildFieldCard(
                label: "Nome da Oferta",
                icon: Icons.fastfood_rounded,
                child: buildField(
                  "Ex: Arroz Tio João 5kg",
                  productControllerName,
                ),
              ),

              // Descrição
              _buildFieldCard(
                label: "Detalhes (Descrição)",
                icon: Icons.description_rounded,
                child: buildField(
                  "Descreva a oferta em detalhes...",
                  productControllerDescription,
                  maxLines: 4,
                ),
              ),

              // Preços
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildFieldCard(
                      label: "Preço Atual",
                      icon: Icons.attach_money_rounded,
                      child: buildField(
                        "12.50",
                        productControllerPriceNow,
                        keyboard: TextInputType.number,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildFieldCard(
                      label: "Preço Normal",
                      icon: Icons.local_offer_rounded,
                      child: buildField(
                        "20.00",
                        productControllerPriceOld,
                        keyboard: TextInputType.number,
                        isRequired: false,
                      ),
                    ),
                  ),
                ],
              ),

              // Categoria e Estoque (Duas variáveis essenciais agrupadas)
              _buildFieldCard(
                label: "Categoria",
                icon: Icons.category_rounded,
                child: DropdownButtonFormField2<String>(
                  isDense: true,
                  decoration: customInputDecoration("Selecione a categoria"),
                  value: selectedCategory,
                  hint: Padding(
                    padding: const EdgeInsets.only(
                      left: 4,
                      top: 1
                    ),
                    child: const Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        "Selecione a categoria",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Selecione a categoria";
                    }
                    return null;
                  },
                  items: categories
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              e,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) =>
                      setState(() => selectedCategory = value),
                  dropdownStyleData: DropdownStyleData(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  menuItemStyleData: const MenuItemStyleData(
                    padding: EdgeInsets.zero,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _buildFieldCard(
                label: "Estoque",
                icon: Icons.inventory_2_rounded,
                child: buildField(
                  "0",
                  productControllerStock,
                  keyboard: TextInputType.number,
                ),
              ),

              // Loja
              _buildFieldCard(
                label: "Loja",
                icon: Icons.store_rounded,
                child: buildField("Nome da Loja", productControllerStore),
              ),

              // Imagem do Produto
              _buildFieldCard(
                label: "Imagem de Destaque",
                icon: Icons.image_rounded,
                child: TextFormField(
                  controller: productControllerImage,
                  readOnly: true,
                  validator: (value) {
                    if (selectedImage == null || selectedImage!.isEmpty) {
                      return "Escolha uma imagem para destacar a oferta.";
                    }
                    return null;
                  },
                  decoration:
                      customInputDecoration(
                        "Clique para escolher a imagem",
                      ).copyWith(
                        suffixIcon: IconButton(
                          icon: const Icon(
                            Icons.photo_library_outlined,
                            size: 28,
                          ),
                          color: kPrimaryColor,
                          onPressed: _showImageSelectionDialog,
                        ),
                      ),
                ),
              ),

              const SizedBox(height: 24),

              // Botões de Ação
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white,
                        side: const BorderSide(color: kPrimaryColor, width: 2),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.popAndPushNamed(context, "/storePage"),
                      child: const Text(
                        "Cancelar",
                        style: TextStyle(
                          color: kPrimaryColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: kAccentColor.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kAccentColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      onPressed: salvarProduto,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          SizedBox(width: 6),
                          Icon(Icons.check_circle_outline, size: 20),
                          SizedBox(width: 8),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              "Salvar Produto",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
