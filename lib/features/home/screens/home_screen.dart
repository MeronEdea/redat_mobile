import 'package:flutter/material.dart';
import 'package:redat_mobile/features/home/widgets/favorite_card.dart';
import 'package:redat_mobile/features/home/widgets/skill_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // AppBar section
              AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                title: const Text(
                  'Home',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.settings, color: Colors.black54),
                    onPressed: () {},
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Search Bar
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Favorites
              const Text(
                'Favorites',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 150,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    final names = ['Sophia', 'Emily', 'Olivia'];
                    final ratings = ['4.9 (123)', '4.8 (234)', '4.7 (190)'];
                    return FavoriteCard(
                      name: names[index],
                      rating: ratings[index],
                      imagePath: 'assets/images/test.jpg',
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // Skill
              const Text(
                'Skill',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    SkillCard(
                      title: 'Cleaning',
                      subtitle: '123 maids',
                      imagePath: 'assets/images/cleaning.jpg',
                    ),
                    SkillCard(
                      title: 'Cooking',
                      subtitle: '234 maids',
                      imagePath: 'assets/images/cooking.jpg',
                    ),
                    SkillCard(
                      title: 'Laundry',
                      subtitle: '345 maids',
                      imagePath: 'assets/images/laundry.jpg',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Area
              const Text(
                'Area',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    SkillCard(
                      title: 'City',
                      subtitle: '123 maids',
                      imagePath: 'assets/images/city.jpg',
                    ),
                    SkillCard(
                      title: 'Suburb',
                      subtitle: '234 maids',
                      imagePath: 'assets/images/suburb.jpg',
                    ),
                    SkillCard(
                      title: 'Rural',
                      subtitle: '345 maids',
                      imagePath: 'assets/images/test.jpg',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
