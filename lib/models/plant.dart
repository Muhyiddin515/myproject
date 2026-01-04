class Plant {
  final int id;
  final String name;
  final String info;
  final String image;

  Plant({
    required this.id,
    required this.name,
    required this.info,
    required this.image,
  });

  factory Plant.fromJson(Map<String, dynamic> json) {
    return Plant(
      id: json['id'],
      name: json['name'],
      info: json['info'] ?? '',
      image: _mapImage(json['name']),
    );
  }

  static String _mapImage(String name) {
    switch (name.toLowerCase()) {
      case 'cactus':
        return 'assets/cactus.jpg';
      case 'fern':
        return 'assets/fern.jpg';
      case 'sunflower':
        return 'assets/sunflower.jpg';
      default:
        return 'assets/placeholder.jpg';
    }
  }
}
