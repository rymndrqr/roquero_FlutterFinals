class Game {
  final String id;
  final String title;
  final String genre;
  final String image; // asset path
  bool isFavorite;

  Game({
    required this.id,
    required this.title,
    required this.genre,
    required this.image,
    this.isFavorite = false,
  });
}
