import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AgeScreen extends StatefulWidget {
  const AgeScreen({super.key});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
  int? age;
  String category = "";
  bool loading = false;
  TextEditingController controller = TextEditingController();

  Future<void> getAge() async {
    setState(() {
      loading = true;
    });

    final response = await http.get(
      Uri.parse("https://api.agify.io/?name=${controller.text}"),
    );

    final data = jsonDecode(response.body);

    int predictedAge = data["age"] ?? 0;

    String cat;
    if (predictedAge <= 17) {
      cat = "Joven";
    } else if (predictedAge <= 59) {
      cat = "Adulto";
    } else {
      cat = "Anciano";
    }

    setState(() {
      age = predictedAge;
      category = cat;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Predicción de Edad")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: "Ingresa un nombre",
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(onPressed: getAge, child: const Text("Predecir")),

            const SizedBox(height: 40),

            if (loading) const CircularProgressIndicator(),

            if (!loading && age != null)
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                  ),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.cake, size: 60, color: Colors.white),
                    const SizedBox(height: 10),
                    Text(
                      "Edad: $age",
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      category,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
