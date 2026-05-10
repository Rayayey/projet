import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/api_service.dart';

class DocumentScreen extends StatefulWidget {
  const DocumentScreen({super.key});

  @override
  State<DocumentScreen> createState() => _DocumentScreenState();
}

class _DocumentScreenState extends State<DocumentScreen> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final bloodController = TextEditingController();
  final allergyController = TextEditingController();
  final maladieController = TextEditingController();

  final medicamentController = TextEditingController();
  final doseController = TextEditingController();
  final nbrController = TextEditingController();
  final descriptionController = TextEditingController();

  bool loading = false;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      nameController.text = prefs.getString("name") ?? "";
      ageController.text = prefs.getString("age") ?? "";
      bloodController.text = prefs.getString("blood") ?? "";
      allergyController.text = prefs.getString("allergy") ?? "";
      maladieController.text = prefs.getString("maladie") ?? "";
    });
  }

  Future<void> saveAll() async {
    setState(() => loading = true);

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("name", nameController.text);
    await prefs.setString("age", ageController.text);
    await prefs.setString("blood", bloodController.text);
    await prefs.setString("allergy", allergyController.text);
    await prefs.setString("maladie", maladieController.text);

    String userId = prefs.getString("user_id") ?? "1";

    try {
      // DOSSIER
      await ApiService.saveDossier(
        patientId: userId,
        maladie: maladieController.text,
        notes:
            "Nom: ${nameController.text}, Age: ${ageController.text}, Blood: ${bloodController.text}, Allergy: ${allergyController.text}",
      );

      // PRESCRIPTION
      await ApiService.savePrescription(
        patientId: userId,
        medicaments: medicamentController.text,
        dose: doseController.text,
        nbr: nbrController.text,
        description: descriptionController.text,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✔ Sauvegarde réussie")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Erreur: $e")),
      );
    }

    setState(() => loading = false);
  }

  Widget field(String label, TextEditingController c, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.blue),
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

  Widget card(String title, IconData icon, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.blue),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Divider(height: 25),
          ...children,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),

      appBar: AppBar(
        title: const Text("💙 Dossier Médical"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            card("Informations Patient", Icons.person, [
              field("Nom", nameController, Icons.person),
              field("Âge", ageController, Icons.cake),
              field("Groupe sanguin", bloodController, Icons.bloodtype),
              field("Allergies", allergyController, Icons.warning),
              field("Maladie", maladieController, Icons.local_hospital),
            ]),

            card("Prescription", Icons.medical_services, [
              field("Médicaments", medicamentController, Icons.medication),
              field("Dose", doseController, Icons.bolt),
              field("Nbr / jour", nbrController, Icons.timer),
              field("Description", descriptionController, Icons.notes),
            ]),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: loading ? null : saveAll,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "💾 Sauvegarder",
                        style: TextStyle(fontSize: 16),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
