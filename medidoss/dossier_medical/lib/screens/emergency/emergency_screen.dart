import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {

  final bloodController = TextEditingController();
  final allergyController = TextEditingController();
  final maladieController = TextEditingController();
  final contactController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // 📥 LOAD
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      bloodController.text = prefs.getString("blood") ?? "";
      allergyController.text = prefs.getString("allergy") ?? "";
      maladieController.text = prefs.getString("maladie") ?? "";
      contactController.text = prefs.getString("contact") ?? "";
    });
  }

  // 💾 SAVE
  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("blood", bloodController.text);
    await prefs.setString("allergy", allergyController.text);
    await prefs.setString("maladie", maladieController.text);
    await prefs.setString("contact", contactController.text);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Données urgence sauvegardées ✔")),
    );
  }

  // 📞 APPEL RÉEL
  Future<void> appelerUrgence(String numero) async {
    final Uri url = Uri.parse("tel:$numero");

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Impossible d'appeler")),
      );
    }
  }

  Widget buildField(String label, TextEditingController controller, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEF2F2),

      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text("🚨 Urgence Médicale"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // 🔴 HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(Icons.warning, color: Colors.white, size: 40),
                  SizedBox(height: 10),
                  Text(
                    "INFORMATIONS D'URGENCE",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ✍️ INPUTS
            buildField("Groupe sanguin", bloodController, Icons.bloodtype),
            buildField("Allergies", allergyController, Icons.warning),
            buildField("Maladies", maladieController, Icons.local_hospital),
            buildField("Contact urgence", contactController, Icons.phone),

            const SizedBox(height: 20),

            // 💾 SAVE
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.all(15),
                ),
                child: const Text("Sauvegarder"),
              ),
            ),

            const SizedBox(height: 15),

            // 📞 APPEL RÉEL
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (contactController.text.isNotEmpty) {
                    appelerUrgence(contactController.text);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Ajoute un numéro d'urgence")),
                    );
                  }
                },
                icon: const Icon(Icons.call),
                label: const Text("Appeler urgence"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: const EdgeInsets.all(15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

