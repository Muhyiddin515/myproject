import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/plant.dart';   // <-- استيراد كلاس Plant واللائحة الجديدة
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
  bool _isExpanded = false; // هل القائمة تحت الصندوق مفتوحة؟

  void _toggleList() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  void _selectPlant(int index) {
    setState(() {
      _currentIndex = index;
      _isExpanded = false; // سكّر القائمة بعد الاختيار
    });
  }

  @override
  Widget build(BuildContext context) {
    final plant = plantList[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text('Plant Care — Home'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              'Hello, ${widget.user.name} 👋',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),


            GestureDetector(
              onTap: _toggleList,
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // نصوص على اليسار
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
                    // السهم
                    Icon(
                      _isExpanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                    ),
                  ],
                ),
              ),
            ),


            if (_isExpanded) ...[
              const SizedBox(height: 4),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Column(
                  children: List.generate(plantList.length, (index) {
                    final p = plantList[index];
                    final bool isSelected = index == _currentIndex;

                    return TextButton(
                      onPressed: () => _selectPlant(index),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        alignment: Alignment.centerLeft,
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
                            const Icon(
                              Icons.check,
                              color: Colors.green,
                            ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ],

            const SizedBox(height: 24),

            // تفاصيل النبتة
            Text(
              plant.name,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text('💧 Watering: ${plant.water}'),
            const SizedBox(height: 4),
            Text('☀️ Light: ${plant.light}'),
            const SizedBox(height: 4),
            Text('🌡️ Temperature: ${plant.temp}'),
            const SizedBox(height: 20),

            // الصورة
           Center(
              child: Image.asset(
                plant.imagePath,
                width: 200,
                height: 200,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 24),

            // زر الكويز
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const QuizPage(),
                    ),
                  );
                },
                child: const Text('Go to quiz'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
