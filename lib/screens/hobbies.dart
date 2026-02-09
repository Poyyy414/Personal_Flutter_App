import 'package:flutter/material.dart';

class HobbiesScreen extends StatelessWidget {
  const HobbiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> hobbies = [
      {'image': 'assets/coding.jpg', 'label': 'Coding'},
      {'image': 'assets/guitar.jpg', 'label': 'Playing Guitar'},
      {'image': 'assets/bass.jpg', 'label': 'Playing Bass'},
      {'image': 'assets/basketball.jpg', 'label': 'Basketball'},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[50], 
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.8, 
        ),
        itemCount: hobbies.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            clipBehavior: Clip.antiAlias, 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 4,
                  child: Image.asset(
                    hobbies[index]['image']!,
                    fit: BoxFit.cover,
                  
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.deepPurple[50],
                      child: const Icon(Icons.broken_image, color: Colors.deepPurple),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    color: Colors.white,
                    child: Text(
                      hobbies[index]['label']!,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.deepPurple,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}