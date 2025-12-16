import 'package:flutter/material.dart';
import 'package:ofertoo/classes/classOffers.dart';
import 'package:ofertoo/data/mockData.dart';
import 'package:ofertoo/pages/HomePage.dart';
import 'package:ofertoo/pages/ListPage.dart';
import 'package:ofertoo/pages/SearchPage.dart';
import 'package:ofertoo/pages/UserPage.dart';

class Navegator extends StatefulWidget {
  const Navegator({super.key});

  @override
  State<Navegator> createState() => _NavegatorState();
}

class _NavegatorState extends State<Navegator> {
  int currentIndex_ = 0;
  int lastSeenCount = 0;

  final List<Widget> listPage = [
    const HomePage(),
    const SearchPage(),
    const ListPage(), // Carrinho
    const UserPage(), // Novo: Perfil
  ];

  @override
  void initState() {
    super.initState();
    lastSeenCount = cartOffers.value.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0Xff1E63C1),
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(
            "Ofertô",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 21,
            ),
          ),
        ),
        actions: [
          // Se quiser, pode remover o ícone da pessoa aqui, já que teremos o Perfil no BottomNav
        ],
      ),
      body: IndexedStack(index: currentIndex_, children: listPage),
      bottomNavigationBar: ValueListenableBuilder<List<Offers>>(
        valueListenable: cartOffers,
        builder: (context, cartItem, _) {
          final count = cartItem.length - lastSeenCount;

          return Theme(
            data: Theme.of(context).copyWith(
              splashFactory: NoSplash.splashFactory,
              highlightColor: Colors.transparent,
            ),
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: currentIndex_,
              backgroundColor: Colors.white,
              unselectedItemColor: Colors.black,
              selectedItemColor: const Color(0Xff1E63C1),
              onTap: (index) {
                if (index >= listPage.length) return;
                setState(() {
                  currentIndex_ = index;
                  if (index == 2) lastSeenCount = cartItem.length;
                });
              },
              items: [
                buildNavItem(Icons.house, "Início", 0),
                buildNavItem(Icons.search, "Pesquisar", 1),
                BottomNavigationBarItem(
                  label: "Carrinho",
                  icon: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AnimatedScale(
                        scale: currentIndex_ == 2 ? 1.2 : 1.0,
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOut,
                        child: const Icon(Icons.shopping_basket_sharp, size: 28),
                      ),
                      if (count > 0)
                        Positioned(
                          right: -6,
                          top: -4,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                            child: Text(
                              '$count',
                              style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                buildNavItem(Icons.person_outline, "Perfil", 3), // Novo botão Perfil
              ],
            ),
          );
        },
      ),
    );
  }

  BottomNavigationBarItem buildNavItem(IconData icon, String label, int index) {
    return BottomNavigationBarItem(
      label: label,
      icon: AnimatedScale(
        scale: currentIndex_ == index ? 1.2 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: Icon(icon, size: 28),
      ),
    );
  }
}
