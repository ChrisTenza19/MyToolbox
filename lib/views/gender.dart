import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  String gender = "";
  bool loading = false;
  TextEditingController controller = TextEditingController();

  Future<void> getGender() async {
    setState(() {
      loading = true;
    });

    final response = await http.get(
      Uri.parse("https://api.genderize.io/?name=${controller.text}"),
    );

    final data = jsonDecode(response.body);

    setState(() {
      gender = data["gender"] ?? "No encontrado";
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    Color resultColor = gender == "male"
        ? Colors.blue
        : gender == "female"
        ? Colors.pink
        : Colors.grey;

    return Scaffold(
      appBar: AppBar(title: const Text("Predicción de Género")),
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

            ElevatedButton(
              onPressed: getGender,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text("Predecir"),
            ),

            const SizedBox(height: 40),

            if (loading) const CircularProgressIndicator(),

            if (!loading && gender.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: resultColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: resultColor, width: 2),
                ),
                child: Column(
                  children: [
                    Icon(Icons.person, size: 60, color: resultColor),
                    const SizedBox(height: 10),
                    Text(
                      gender.toUpperCase(),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: resultColor,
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
