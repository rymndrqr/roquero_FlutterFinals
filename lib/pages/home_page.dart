import 'package:flutter/material.dart';
import '../models/game_model.dart';
import '../widgets/game_card.dart';

class HomePage extends StatefulWidget {
  final List<Game> initialGames;
  const HomePage({Key? key, required this.initialGames}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late List<Game> games;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    games = List<Game>.from(widget.initialGames);
  }

  void _openDetails(Game game) {
    Navigator.pushNamed(context, '/details', arguments: game);
  }

  void _toggleFavorite(Game game) {
    setState(() {
      final idx = games.indexWhere((g) => g.id == game.id);
      if (idx != -1) games[idx].isFavorite = !games[idx].isFavorite;
    });
  }

  void _onNavTap(int index) {
    setState(() => _selectedIndex = index);
    if (index == 1) Navigator.pushNamed(context, '/settings');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("GameVault"),
        centerTitle: true,
        elevation: 2,
      ),

      body: Column(
        children: [
          // A top banner container
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Expanded(
                  child: Text(
                    'Welcome to GameVault — store your favorite mobile games in one place!',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),

          // Expanded list
          Expanded(
            child: ListView.builder(
              itemCount: games.length,
              itemBuilder: (context, index) {
                final game = games[index];
                return GameCard(
                  game: game,
                  onTap: _openDetails,
                  onToggleFavorite: _toggleFavorite,
                );
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomAppBar(
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () => _onNavTap(0),
                icon: const Icon(Icons.home),
              ),
              IconButton(
                onPressed: () => _onNavTap(1),
                icon: const Icon(Icons.settings),
              ),
              IconButton(
                onPressed: () => _onNavTap(2),
                icon: const Icon(Icons.info),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
