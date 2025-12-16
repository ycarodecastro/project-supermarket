import 'package:flutter/material.dart';
import 'package:ofertoo/classes/classOffers.dart';
import 'package:ofertoo/data/mockData.dart';
import 'package:ofertoo/widgets/BuildSearchCard.dart';
import 'package:ofertoo/widgets/BuildTitle.dart';
import 'package:ofertoo/widgets/BuildToast.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<Offers> filteredProducts = [];
  final TextEditingController _searchController = TextEditingController();
  List<String> searchHistory = [];
  String _lastQuery = '';

  List<String> suggestions = [];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {});
    });
  }

  void _filterProducts(String query) {
    if (query == _lastQuery) return;

    setState(() {
      _lastQuery = query;

      if (query.trim().isEmpty) {
        filteredProducts = [];
        suggestions = [];
        return;
      }

      final searchLower = query.toLowerCase().trim();

      filteredProducts = offers.where((product) {
        final name = product.name.toLowerCase();
        final store = product.store.toLowerCase();
        return name.contains(searchLower) || store.contains(searchLower);
      }).toList();

      suggestions = offers
          .map((p) => p.name)
          .where((name) => name.toLowerCase().startsWith(searchLower))
          .take(6)
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _addToHistory(String query) {
    query = query.trim();
    if (query.isEmpty || searchHistory.contains(query)) return;

    setState(() {
      searchHistory.insert(0, query);
    });
  }

  void _clearHistory() {
    setState(() => searchHistory.clear());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFFbf6f0),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --------------------------------------------------------------
              // BLOCO UNIFICADO: PESQUISA + AUTOCOMPLETE
              // --------------------------------------------------------------
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(width: 1, color: Colors.grey.shade300),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // CAMPO DE PESQUISA
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        child: TextField(
                          controller: _searchController,
                          onChanged: _filterProducts,
                          onSubmitted: _addToHistory,
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.only(top: 10),
                            hintText: "Procurar as melhores promoções...",
                            border: InputBorder.none,
                            prefixIcon: const Icon(
                              Icons.search,
                              color: Color(0Xff1E63C1),
                            ),
                            suffixIcon: _searchController.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(
                                      Icons.close,
                                      color: Colors.grey,
                                    ),
                                    onPressed: () {
                                      _searchController.clear();
                                      _filterProducts("");
                                    },
                                  )
                                : null,
                          ),
                        ),
                      ),

                      // SUGESTÕES – DENTRO DO MESMO CONTAINER
                      if (_searchController.text.isNotEmpty &&
                          suggestions.isNotEmpty)
                        Column(
                          children: suggestions.map((sug) {
                            return Column(
                              children: [
                                Divider(height: 1, color: Colors.grey.shade300),
                                ListTile(
                                  dense: true,
                                  title: Text(sug),
                                  leading: const Icon(
                                    Icons.north_west,
                                    color: Colors.black54,
                                  ),
                                  onTap: () {
                                    _searchController.text = sug;
                                    _filterProducts(sug);
                                    _addToHistory(sug);
                                  },
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // --------------------------------------------------------------
              // HISTÓRICO
              // --------------------------------------------------------------
              if (_lastQuery.isEmpty) ...[
                SizedBox(height: 4),
                Row(
                  children: [
                    SectionTitle(title: "Historico de Pesquisa"),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10, left: 35),
                      child: GestureDetector(
                        onTap: _clearHistory,
                        child: Text(
                          "Limpar Tudo",
                          style: TextStyle(
                              color: Colors.grey.shade600, fontWeight: FontWeight.bold, fontSize: 12, decoration: TextDecoration.underline),
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 10,
                    children: searchHistory.map((item) {
                      return GestureDetector(
                        onTap: () {
                          _searchController.text = item;
                          _filterProducts(item);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Color.fromARGB(186, 255, 236, 208),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Color.fromARGB(255, 185, 111, 0),
                            ),
                          ),
                          child: Text(
                            item,
                            style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                SizedBox(height: 24),

                SectionTitle(title: "Produtos mais Procurados"),
              ],

              const SizedBox(height: 2),

              // --------------------------------------------------------------
              // RESULTADOS
              // --------------------------------------------------------------
              if (_lastQuery.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "${filteredProducts.length} resultados encontrados",
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

              if (filteredProducts.isNotEmpty)
                ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = filteredProducts[index];
                    return BuildSearchCards(
                      product: product,
                      onTap: () {
                        cartOffers.value = [...cartOffers.value, product];
                        CustomToast.show(
                          context,
                          title: "Produto adicionado",
                          message: "${product.name} foi adicionado com sucesso",
                        );
                      },
                    );
                  },
                ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
