import 'package:flutter/material.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> educationList = [
      {'year': "2023–Present", 'degree': "Bachelor of Science in Computer Science", 'school': "Naga College Foundation", 'logo': "assets/naga_college.jpg"},
      {'year': "2017–2023", 'degree': "Junior and Senior High School", 'school': "Calabanga National Science High School", 'logo': "assets/cnshs.jpg"},
      {'year': "2011–2017", 'degree': "Elementary", 'school': "Calabanga Central Division Pilot School", 'logo': "assets/ccdp.png"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      itemCount: educationList.length,
      itemBuilder: (context, index) {
        final edu = educationList[index];
        return IntrinsicHeight(
          child: Row(
            children: [
              Column(
                children: [
                  Container(width: 12, height: 12, decoration: const BoxDecoration(color: Colors.deepPurple, shape: BoxShape.circle)),
                  
                  if (index != educationList.length - 1) 
                    Expanded(child: Container(width: 2, color: Colors.deepPurple[100])),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 24),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                  
                        color: const Color(0x1A000000), 
                        blurRadius: 10, 
                        offset: const Offset(0, 4)
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(edu['logo']!, width: 50, height: 50, fit: BoxFit.cover),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(edu['school']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                            Text(edu['degree']!, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                            const SizedBox(height: 4),
                            Text(edu['year']!, style: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}