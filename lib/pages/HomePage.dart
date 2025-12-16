import 'package:flutter/material.dart';
import 'package:ofertoo/classes/classOffers.dart';
import 'package:ofertoo/data/mockData.dart';
import 'package:ofertoo/pages/MapPage.dart';
import 'package:ofertoo/widgets/BuildCarrosel.dart';
import 'package:ofertoo/widgets/BuildHomeCard.dart';
import 'package:ofertoo/widgets/BuildIcon.dart';
import 'package:ofertoo/widgets/BuildTitle.dart';
import 'package:ofertoo/widgets/BuildToast.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  /// Filtra apenas produtos que estão em oferta
  List<Offers> get currentOffers =>
      offers.where((p) => p.oldPrice > p.currentPrice).toList();

  @override
  Widget build(BuildContext context) {
    final offersToShow = currentOffers;

    return SafeArea(
      child: Scaffold(
              backgroundColor: const Color(0XFFFbf6f0),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              // ================= Seção de Promoções =================
              SectionTitle(title: "Promoções Especiais"),
              const SizedBox(height: 8),
              offersToShow.isNotEmpty
                  ? BuildCarrosel(
                      product: offersToShow,
                    )
                  : _emptyState("Nenhuma oferta disponível no momento"),
              const SizedBox(height: 30),

              // ================= Seção de Categorias =================
              SectionTitle(title: "Categorias"),
              const SizedBox(height: 8),
              BuildIcons(),
              const SizedBox(height: 30),

              // ================= Seção de Recomendações =================
              SectionTitle(title: "Recomendações"),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: offersToShow.isEmpty
                    ? _emptyState("Nenhuma oferta para mostrar nas recomendações")
                    : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          mainAxisExtent: 300,
                        ),
                        itemCount: offersToShow.length,
                        itemBuilder: (context, index) {
                          final product = offersToShow[index];
                          return BuildHomeCards(
                            product: product,
                            onAdd: () {
                              cartOffers.value = [
                                ...cartOffers.value,
                                product,
                              ];

                              CustomToast.show(
                                context,
                                title: "Produto adicionado",
                                message: "Oferta adicionada ao carrinho",
                              );
                            },
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => MapPage(product: product),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  /// Widget para exibir quando não há produtos/ofertas
  Widget _emptyState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(50),
              ),
              padding: const EdgeInsets.all(20),
              child: const Icon(Icons.search_off, size: 60, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            Text(
              message,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
