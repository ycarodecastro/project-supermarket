import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ofertoo/classes/classOffers.dart';

class BuildCarrosel extends StatefulWidget {
  final List<Offers> product;
  const BuildCarrosel({required this.product, super.key});

  @override
  State<BuildCarrosel> createState() => _BuildCarroselState();
}

class _BuildCarroselState extends State<BuildCarrosel> {
  final PageController _pageController = PageController();
  int _current = 0;
  Timer? _timer;

  List<Offers> get bestPromotions {
    List<Offers> sorted = List.from(widget.product);
    sorted.sort((a, b) => b.promo.compareTo(a.promo));
    return sorted.take(5).toList();
  }

  void _startAutoScroll() {
    _timer?.cancel(); // Cancela se já existir
    _timer = Timer.periodic(const Duration(seconds: 8), (timer) {
      if (_pageController.hasClients) {
        final nextPage = (_current + 1) % bestPromotions.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _restartTimer() {
    _startAutoScroll();
  }

  @override
  void initState() {
    super.initState();
    _startAutoScroll();

    _pageController.addListener(() {
      final newPage = _pageController.page?.round() ?? 0;
      if (newPage != _current) {
        setState(() => _current = newPage);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final promoProducts = bestPromotions;

    return GestureDetector(
      // 🖐️ Se o usuário tocar e arrastar, reinicia o cronômetro
      onPanDown: (_) {
        _timer?.cancel();
      },
      onPanEnd: (_) {
        _restartTimer();
      },
      child: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox(
                    height: 240,
                    width: double.infinity,
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const BouncingScrollPhysics(),
                      itemCount: promoProducts.length,
                      itemBuilder: (context, index) {
                        final product = promoProducts[index];

                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 700),
                          switchInCurve: Curves.easeIn,
                          switchOutCurve: Curves.easeOut,
                          child: Stack(
                            key: ValueKey<String>(product.name),
                            fit: StackFit.expand,
                            children: [
                              Image.asset(product.image ?? "  ", fit: BoxFit.cover),

                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      Colors.black.withOpacity(0.6),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),

                              Positioned(
                                left: 16,
                                bottom: 30,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: Colors.red,
                                      ),

                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        child: Text(
                                          "OFERTA",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontFamily: 'Montserrat',
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),

                                    SizedBox(height: 4),
                                    Text(
                                      product.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontFamily: 'Montserrat',
                                        fontWeight: FontWeight.w900,
                                        shadows: [
                                          Shadow(
                                            blurRadius: 3,
                                            color: Colors.black,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          "R\$ ${product.oldPrice.toStringAsFixed(2)}",
                                          style: const TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontWeight: FontWeight.w700,
                                            fontSize: 12,
                                            color: Color.fromARGB(
                                              255,
                                              211,
                                              211,
                                              211,
                                            ),
                                            decoration:
                                                TextDecoration.lineThrough,
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          "R\$ ${product.currentPrice.toStringAsFixed(2)}",
                                          style: const TextStyle(
                                            color: Color.fromARGB(
                                              255,
                                              67,
                                              209,
                                              71,
                                            ),
                                            fontSize: 22,
                                            fontFamily: 'Montserrat',
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),

          // 🔘 Indicadores
          Positioned(
            left: 156,
            bottom: 10,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: const Color.fromARGB(100, 136, 136, 136),
              ),
              child: Padding(
                padding: const EdgeInsets.all(3.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(promoProducts.length, (index) {
                    final isActive = index == _current;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      width: isActive ? 22 : 8,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
