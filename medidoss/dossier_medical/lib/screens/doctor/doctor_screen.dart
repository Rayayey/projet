import 'package:flutter/material.dart';
import 'patients_screen.dart';
import 'dossiers_screen.dart';

class DoctorScreen extends StatelessWidget {
  const DoctorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Espace Médecin"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.medical_services, size: 80, color: Colors.blue),

            const SizedBox(height: 20),

            const Text(
              "Bienvenue Docteur",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            // 🔹 BOUTON PATIENTS
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PatientsScreen(),
                    ),
                  );
                },
                child: const Text("👥 Liste des patients"),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 BOUTON DOSSIERS
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DossiersScreen(),
                    ),
                  );
                },
                child: const Text("📁 Dossiers médicaux"),


              ),
            ),
          ],
        ),
      ),
    );
  }
}

