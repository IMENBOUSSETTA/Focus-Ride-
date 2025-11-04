import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'home_screen.dart';
import 'order.dart';
import 'wallet.dart';
import 'facts.dart';
import 'tips.dart';
import 'profile.dart';
import 'about.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int currentTabIndex = 0;

  // Liste des pages à afficher
  late HomeScreen home;
  late Order order;
  late Wallet wallet;
  late Facts facts;
  late Tips tips;
  late Profile profile;
  late About about;

  @override
  void initState() {
    super.initState();
    home = HomeScreen(); // Page d'accueil
    about = About();
    order = Order(); // Page de commande
    wallet = Wallet(); // Page du portefeuille
    facts = Facts(); // Page des faits
    tips = Tips(); // Page des astuces
    profile = Profile(); // Page du profil
  }

  List<Widget> pages = [];

  @override
  Widget build(BuildContext context) {
    pages = [home, about, order, wallet, facts, tips, profile]; // Les pages pour BottomNav

    return Scaffold(
      body: pages[currentTabIndex], // Afficher la page selon l'index sélectionné
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.white,
        color: Color(0xFF90CAF9),
        items: <Widget>[
          Icon(Icons.home, size: 30),
          Icon(Icons.settings, size: 30),
          Icon(Icons.play_circle, size: 30),
          Icon(Icons.account_balance_wallet, size: 30),
          Icon(Icons.info, size: 30),
          Icon(Icons.lightbulb, size: 30),
          Icon(Icons.code, size: 30),
        ],
        onTap: (int index) {
          setState(() {
            currentTabIndex = index; // Changer de page lorsqu'un icône est sélectionné
          });
        },
      ),
    );
  }
}