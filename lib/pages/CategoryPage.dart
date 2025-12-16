import 'package:flutter/material.dart';
import 'package:ofertoo/classes/classOffers.dart';
import 'package:ofertoo/data/mockData.dart';
import 'package:ofertoo/widgets/BuildSearchCard.dart';
import 'package:ofertoo/widgets/BuildToast.dart';

class CategoryPage extends StatefulWidget {
  final String categoryName;

  const CategoryPage({
    super.key,
    required this.categoryName,
  });

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  final TextEditingController _searchController = TextEditingController();

  static const _primaryColor = Color(0Xff1E63C1);
  static const _backgroundColor = Color(0XFFFbf6f0);

    List<Offers> get _categoryProducts => offers
    .where(
      (p) => p.category.toLowerCase() == widget.categoryName.toLowerCase(),
    )
    .toList();


  List get _filteredProducts {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) return _categoryProducts;

    return _categoryProducts
        .where((p) => p.name.toLowerCase().contains(query))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final productsToShow = _filteredProducts;

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _primaryColor,
        centerTitle: true,
        title: Text(
          widget.categoryName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 21,
            color: Colors.white
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 15),
          _buildSearchBar(),
          const SizedBox(height: 20),

          Expanded(
            child: productsToShow.isEmpty
                ? _emptyState()
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 20),
                    itemCount: productsToShow.length,
                    itemBuilder: (context, index) {
                      final product = productsToShow[index];
                      return BuildSearchCards(
                        product: product,
                        onTap: () {
                          cartOffers.value = [
                            ...cartOffers.value,
                            product,
                          ];

                          CustomToast.show(
                            context,
                            title: "Produto adicionado",
                            message:
                                "O produto foi adicionado ao carrinho",
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: _searchController,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: "Procurar produtos...",
          prefixIcon: const Icon(Icons.search, color: _primaryColor),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(25)),
            borderSide: BorderSide(color: _primaryColor, width: 2),
          ),
        ),
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.search_off, size: 70, color: Colors.grey),
          SizedBox(height: 10),
          Text(
            "Nenhum produto encontrado",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
