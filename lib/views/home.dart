import 'package:flutter/material.dart';
import 'gender.dart';
import 'age.dart';
import 'universities.dart';
import 'weather.dart';
import 'pokemon.dart';
import 'wordpress.dart';
import 'about.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ToolBox App"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // Imagen principal
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.withOpacity(0.4),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  "assets/toolbox.png",
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  buildCard(context, "Género", Icons.person, GenderScreen()),
                  buildCard(context, "Edad", Icons.cake, AgeScreen()),
                  buildCard(
                    context,
                    "Universidades",
                    Icons.school,
                    UniversitiesScreen(),
                  ),
                  buildCard(context, "Clima", Icons.cloud, WeatherScreen()),
                  buildCard(
                    context,
                    "Pokémon",
                    Icons.catching_pokemon,
                    PokemonScreen(),
                  ),
                  buildCard(
                    context,
                    "Noticias",
                    Icons.article,
                    WordpressScreen(),
                  ),
                  buildCard(context, "Acerca de", Icons.info, AboutScreen()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard(
    BuildContext context,
    String title,
    IconData icon,
    Widget screen,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
