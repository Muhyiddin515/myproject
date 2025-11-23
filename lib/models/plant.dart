class Plant {
  final String name;
  final String water;
  final String light;
  final String temp;
  final String imagePath;

  Plant({
    required this.name,
    required this.water,
    required this.light,
    required this.temp,
    required this.imagePath,
  });
}

// لائحة النباتات — قاعدة البيانات الصغيرة
final List<Plant> plantList = [
  Plant(
    name: 'Cactus',
    water: 'Once per week',
    light: 'Bright, indirect light',
    temp: '18–25°C (Moderate)',
    imagePath: 'assets/cactus.jpg',
  ),
  Plant(
    name: 'Fern',
    water: 'Every 2–3 days',
    light: 'Medium / indirect light',
    temp: '16–22°C (Cool)',
    imagePath: 'assets/fern.jpg',
  ),
  Plant(
    name: 'Sunflower',
    water: 'Daily (keep soil slightly moist)',
    light: 'Full sun / strong light',
    temp: '20–30°C (Warm)',
    imagePath: 'assets/sunflower.jpg',
  ),
];
