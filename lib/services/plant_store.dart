import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/plant.dart';

class PlantStore {
  static const String _url =
      'http://plantcare.atwebpages.com/api/get_plants.php';

  static Future<List<Plant>> fetchPlants() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['success'] == true) {
        return (data['plants'] as List)
            .map((e) => Plant.fromJson(e))
            .toList();
      }
    }

    throw Exception('Failed to load plants');
  }
}
