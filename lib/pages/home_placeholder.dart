import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/plant.dart';
import '../services/plant_store.dart';
import 'login_page.dart';
import 'quiz_page.dart';

class HomePlaceholder extends StatefulWidget {
  final User user;

  const HomePlaceholder({super.key, required this.user});

  @override
  State<HomePlaceholder> createState() => _HomePlaceholderState();
}

class _HomePlaceholderState extends State<HomePlaceholder> {
  int _currentIndex = 0;
  bool _isExpanded = false;

  late Future<List<Plant>> _plantsFuture;

  @override
  void initState() {
    super.initState();
    _plantsFuture = PlantStore.fetchPlants();
  }

  void _toggleList() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  void _selectPlant(int index) {
    setState(() {
      _currentIndex = index;
      _isExpanded = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text('Plant Care — Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<List<Plant>>(
          future: _plantsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Text('❌ Error: ${snapshot.error}'),
              );
            }

            final plants = snapshot.data!;
            if (plants.isEmpty) {
              return const Center(child: Text('No plants found'));
            }

            final plant = plants[_currentIndex];

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 👋 Greeting
                  Text(
                    'Hello, ${widget.user.name} 👋',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),

                  const SizedBox(height: 20),

                  //  Selected plant dropdown
                  GestureDetector(
                    onTap: _toggleList,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.green),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Selected plant',
                                style: TextStyle(color: Colors.grey[700]),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                plant.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            _isExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                          ),
                        ],
                      ),
                    ),
                  ),

                  //  Plant list
                  if (_isExpanded) ...[
                    const SizedBox(height: 4),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.green.shade200),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: List.generate(plants.length, (index) {
                          final p = plants[index];
                          final bool isSelected = index == _currentIndex;

                          return TextButton(
                            onPressed: () => _selectPlant(index),
                            style: TextButton.styleFrom(
                              alignment: Alignment.centerLeft,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    p.name,
                                    style: TextStyle(
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                      color: isSelected
                                          ? Colors.green
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  const Icon(Icons.check,
                                      color: Colors.green),
                              ],
                            ),
                          );
                        }),
                      ),
                    ),
                  ],

                  const SizedBox(height: 24),

                  //  Plant details
                  Text(
                    plant.name,
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  Text(plant.info),

                  const SizedBox(height: 20),

                  //  Image from database URL
                  Center(
                    child: Image.asset(
                      plant.image,
                      width: 220,
                      height: 220,
                      fit: BoxFit.contain,
                    ),
                  ),


                  const SizedBox(height: 24),

                  //  Quiz button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => QuizPage( plant: plant,
                              user: widget.user,),
                          ),
                        );
                      },
                      child: const Text('Go to quiz'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
