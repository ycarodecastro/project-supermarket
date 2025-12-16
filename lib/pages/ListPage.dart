import 'package:flutter/material.dart';
import 'package:ofertoo/classes/classOffers.dart';
import 'package:ofertoo/data/mockData.dart';
import 'package:ofertoo/widgets/AnimatedEntry.dart';
import 'package:ofertoo/widgets/BuildListCard.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:ofertoo/widgets/BuildToast.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final List<GlobalKey<AnimatedEntryState>> _animatedKeys = [];
  final Map<String, int> _initialQuantities = {};

  void _playAllAnimations() {
    for (final key in _animatedKeys) {
      key.currentState?.playAnimation();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0XFFFbf6f0),
      body: ValueListenableBuilder<List<Offers>>(
        valueListenable: cartOffers,
        builder: (context, list, _) {
          if (list.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.shopping_cart_outlined, size: 60),
                  SizedBox(height: 8),
                  Text(
                    "Seu carrinho está vazio",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Adicione produtos para começar sua lista!",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // Conta quantidade por produto
          final Map<String, int> productCounts = {};
          for (var p in list) {
            productCounts[p.name] = (productCounts[p.name] ?? 0) + 1;
          }

          // Lista de produtos únicos
          final List<Offers> uniqueProducts = [];
          for (var p in list) {
            if (!uniqueProducts.any((u) => u.name == p.name)) {
              uniqueProducts.add(p);
            }
          }

          // Quantidades originais
          for (var product in uniqueProducts) {
            _initialQuantities.putIfAbsent(
              product.name,
              () => productCounts[product.name]!,
            );
          }

          // 🔹 Cálculo do total com e sem desconto
          double totalComDesconto = 0;
          double totalSemDesconto = 0;

          for (var product in uniqueProducts) {
            final qnt = productCounts[product.name]!;
            totalComDesconto += product.currentPrice * qnt;
            totalSemDesconto += product.oldPrice * qnt;
          }

          double economia = totalSemDesconto - totalComDesconto;

          return VisibilityDetector(
            key: const Key("listpage_visibility"),
            onVisibilityChanged: (info) {
              if (info.visibleFraction > 0) {
                _playAllAnimations();
              }
            },
            child: Stack(
              children: [
                ListView.builder(
                  itemCount: uniqueProducts.length,
                  itemBuilder: (context, index) {
                    final product = uniqueProducts[index];
                    final quantity = productCounts[product.name]!;
                    final originalQuantity =
                        _initialQuantities[product.name] ?? quantity;

                    final key = _animatedKeys.length > index
                        ? _animatedKeys[index]
                        : GlobalKey<AnimatedEntryState>();
                    if (_animatedKeys.length <= index) {
                      _animatedKeys.add(key);
                    }

                    return AnimatedEntry(
                      key: key,
                      delay: Duration(milliseconds: 200 * index),
                      child: Column(
                        children: [
                          BuildListCards(
                            product: product,
                            quantity: quantity,
                            originalQuantity: originalQuantity,
                            onDelete: () {
                              final updatedList = List<Offers>.from(list)
                                ..removeWhere((p) => p.name == product.name);
                              cartOffers.value = updatedList;

                              CustomToast.show(
                                context,
                                title: "Produto removido",
                                message:
                                    "O seu produto foi removido com sucesso",
                              );
                            },
                            onIncrease: () {
                              cartOffers.value = [...list, product];
                            },
                            onDecrease: () {
                              final i = list.indexWhere(
                                (p) => p.name == product.name,
                              );
                              if (i != -1) {
                                cartOffers.value = List.from(list)
                                  ..removeAt(i);
                              }
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),

                // ------------------------------
                // 🔹 RODAPÉ ATUALIZADO
                // ------------------------------
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 10,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Container(
                      height: 122,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade400,
                            offset: const Offset(0, -2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Preço normal",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                                Text(
                                  "R\$ ${totalSemDesconto.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: Colors.black54,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Preço com desconto",
                                  style: TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.redAccent,
                                  ),
                                ),
                                Text(
                                  "R\$ ${totalComDesconto.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.redAccent,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Você economizou",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: Colors.green,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                Text(
                                  "R\$ ${economia.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
