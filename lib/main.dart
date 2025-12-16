import 'package:flutter/material.dart';
import 'package:ofertoo/Navegator.dart';
import 'package:ofertoo/classes/classOffers.dart';
import 'package:ofertoo/data/mockData.dart';
import 'package:ofertoo/pages/AddProductPage.dart';
import 'package:ofertoo/pages/LoginPage.dart';
import 'package:ofertoo/pages/RegisterPage.dart';
import 'package:ofertoo/pages/SplashPage.dart';
import 'package:ofertoo/pages/StorePage.dart';
import 'package:ofertoo/pages/StoreProfilePage.dart';
import 'package:ofertoo/pages/UserPage.dart';
import 'package:ofertoo/pages/ConfigurePage.dart';
import 'package:ofertoo/services/apiServices.dart';

List<Offers> globalOffers = []; // Lista global para o app

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    globalOffers = await ApiService.fetchOfertas();
    offers.addAll(globalOffers); // <-- adiciona todos os elementos da lista
  } catch (e) {
    globalOffers = []; // fallback
  }

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ofertô',
      initialRoute: "/splashPage",

      routes: {
        "/loginPage": (context) => const LoginPage(),
        "/splashPage": (context) => const SplashPage(),
        "/navegator": (context) => const Navegator(),
        "/registerPage": (context) => const RegisterPage(),
        "/storePage": (context) => const StorePage(),
        "/addProductPage": (context) => const AddProductPage(),
        "/userPage": (context) => const UserPage(),
        "/storeProfilePage":  (context) => const StoreProfilePage(),
        "/configurePage": (context) => const ConfiguracoesPage()
      },
      navigatorObservers: [routeObserver],
    );
  }
}
