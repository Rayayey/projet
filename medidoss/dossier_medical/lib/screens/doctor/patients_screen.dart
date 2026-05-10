
import 'package:flutter/material.dart';
import '../../services/api_service.dart';

class PatientsScreen extends StatefulWidget {
  const PatientsScreen({super.key});

  @override
  State<PatientsScreen> createState() => _PatientsScreenState();
}

class _PatientsScreenState extends State<PatientsScreen> {
  List patients = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadPatients();
  }

  Future<void> loadPatients() async {
    var data = await ApiService.getPatients();
    setState(() {
      patients = data;
      loading = false;
    });
  }

  Future<void> deletePatient(String id) async {
    await ApiService.deletePatient(id);
    loadPatients();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),

      appBar: AppBar(
        title: const Text("👥 Liste des Patients"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.blue,
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : patients.isEmpty
              ? const Center(
                  child: Text(
                    "Aucun patient trouvé",
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(15),
                  itemCount: patients.length,
                  itemBuilder: (context, index) {
                    var p = patients[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 15),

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

                      child: Padding(
                        padding: const EdgeInsets.all(15),

                        child: Row(
                          children: [

                            // Avatar
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: Colors.blue.shade100,
                              child: const Icon(
                                Icons.person,
                                color: Colors.blue,
                                size: 30,
                              ),
                            ),

                            const SizedBox(width: 15),

                            // Infos
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    p['name'] ?? "Sans nom",
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text(
                                    "📞 ${p['phone'] ?? 'N/A'}",
                                    style: TextStyle(
                                      color: Colors.grey.shade700,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text(
                                    "🩺 ${p['maladie'] ?? 'Non définie'}",
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Delete button
                            IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                deletePatient(p['id'].toString());
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
