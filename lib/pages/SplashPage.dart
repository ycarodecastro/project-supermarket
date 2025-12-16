import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _bounceAnimation = CurvedAnimation(
      parent: _bounceController,
      curve: Curves.elasticOut,
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    // Espera a tela aparecer completamente antes de iniciar
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Espera 1 frame adicional para garantir que o frame visível foi exibido
      await Future.delayed(const Duration(milliseconds: 400));
      _startAnimations();
    });
  }

  void _startAnimations() {
    _bounceController.forward();
    Future.delayed(const Duration(milliseconds: 400), () {
      _fadeController.forward();
    });

    Timer(const Duration(seconds: 2), () async {
      if (mounted) {
        final prefs = await SharedPreferences.getInstance();
        final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
        final userType = prefs.getString('tipo'); // normal | store

        if (isLoggedIn) {
          if (userType == "USER") {
            Navigator.pushReplacementNamed(context, '/navegator');
          } else if (userType == "STORE") {
            Navigator.pushReplacementNamed(context, '/storePage');
          } else {
            Navigator.pushReplacementNamed(context, '/loginPage'); // fallback
          }
        } else {
          Navigator.pushReplacementNamed(context, '/loginPage');
        }
      }
    });
  }

  @override
  void dispose() {
    _bounceController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFf8f2e8),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScaleTransition(
              scale: _bounceAnimation,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Image.asset("assets/image/logo.png", scale: 1.2),
              ),
            ),
            const SizedBox(height: 4),
            FadeTransition(
              opacity: _fadeAnimation,
              child: const Text(
                "Ofertô",
                style: TextStyle(
                  fontFamily: "Poppins",
                  fontSize: 66,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2C2C2C),
                ),
              ),
            ),
            FadeTransition(
              opacity: _fadeAnimation,
              child: const Text(
                "As melhores ofertas do mercado",
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF8B8B8B),
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
