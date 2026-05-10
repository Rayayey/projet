import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import '../medicaments/medicament_screen.dart';
import '../documents/document_screen.dart';
import '../profile/profile_screen.dart';
import '../emergency/emergency_screen.dart';
import '../doctor/doctor_screen.dart';

class MainScreen extends StatefulWidget {
  final String role;

  const MainScreen({super.key, this.role = "patient"});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<Widget> screens = widget.role == "doctor"
        ? [
            const DoctorScreen(),
            const ProfileScreen(),
          ]
        : [
            const HomeScreen(),
            const MedicamentScreen(),
            const DocumentScreen(),
            const ProfileScreen(),
            const EmergencyScreen(),
          ];

    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: const Color(0xFF2563EB),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: widget.role == "doctor"
            ? const [
                BottomNavigationBarItem(
                    icon: Icon(Icons.medical_services), label: "Médecin"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.person), label: "Profil"),
              ]


            : const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.medication), label: "Médicaments"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.folder), label: "Documents"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.person), label: "Profil"),
                BottomNavigationBarItem(
                    icon: Icon(Icons.emergency), label: "Urgence"),
              ],
      ),
    );
  }
}
