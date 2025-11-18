import 'package:flutter/material.dart';
import 'models/game_model.dart';
import 'pages/home_page.dart';
import 'pages/details_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(const GameVaultApp());
}

class GameVaultApp extends StatelessWidget {
  const GameVaultApp({Key? key}) : super(key: key);

  // Sample initial list — managing data list here
  List<Game> _sampleGames() {
    return [
      Game(
        id: 'g1',
        title: 'Mobile Legends',
        genre: 'MOBA',
        image: 'images/game1.jpeg',
      ),
      Game(
        id: 'g2',
        title: 'Call of Duty',
        genre: 'FPS',
        image: 'images/game2.png',
      ),
      Game(
        id: 'g3',
        title: 'Clash of Clans',
        genre: 'Strategy',
        image: 'images/game3.jpeg',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobile GameVault',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),

      // Routing (3 routes) — home, details, settings
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(initialGames: _sampleGames()),
        '/details': (context) => const DetailsPage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}
