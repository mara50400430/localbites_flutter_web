class Restaurant {
  final String name;
  final String description;
  final List<Map<String, dynamic>> menu;
  final String image; // new

  Restaurant({
    required this.name,
    required this.description,
    required this.menu,
    required this.image, // new
  });
}
