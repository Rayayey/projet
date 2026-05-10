import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MedicamentScreen extends StatefulWidget {
  const MedicamentScreen({super.key});

  @override
  State<MedicamentScreen> createState() => _MedicamentScreenState();
}

class _MedicamentScreenState extends State<MedicamentScreen> {

  final TextEditingController controller =
      TextEditingController();

  List<String> medicaments = [];

  // ================= INIT =================
  @override
  void initState() {
    super.initState();
    loadMedicaments();
  }

  // ================= LOAD LOCAL =================
  Future<void> loadMedicaments() async {

    final prefs =
        await SharedPreferences.getInstance();

    setState(() {
      medicaments =
          prefs.getStringList("medicaments") ?? [];
    });
  }

  // ================= SAVE LOCAL =================
  Future<void> saveMedicaments() async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setStringList(
      "medicaments",
      medicaments,
    );
  }

  // ================= AJOUT =================
  void ajouterMedicament() async {

    if (controller.text.trim().isEmpty) return;

    setState(() {
      medicaments.add(controller.text.trim());
    });

    controller.clear();

    await saveMedicaments();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Médicament ajouté ✔"),
      ),
    );
  }

  // ================= DELETE =================
  void supprimerMedicament(int index) async {

    setState(() {
      medicaments.removeAt(index);
    });

    await saveMedicaments();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Médicament supprimé 🗑"),
      ),
    );
  }

  // ================= CARD =================
  Widget medicamentCard(
    String nom,
    int index,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white,
            Colors.green.shade50,
          ],
        ),

        borderRadius:
            BorderRadius.circular(25),

        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Row(
          children: [

            // ICON
            Container(
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: Colors.green.shade100,
                shape: BoxShape.circle,
              ),

              child: const Icon(
                Icons.medication,
                color: Colors.green,
                size: 28,
              ),
            ),

            const SizedBox(width: 15),

            // TEXT
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    nom,

                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    "Traitement médical",

                    style: TextStyle(
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),

            // DELETE BUTTON
            Container(
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius:
                    BorderRadius.circular(15),
              ),

              child: IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),

                onPressed: () =>
                    supprimerMedicament(index),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xFFF4F7FF),

      body: SafeArea(
        child: Column(
          children: [

            // ================= HEADER =================
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(30),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.green.shade400,
                    Colors.green.shade700,
                  ],
                ),

                borderRadius:
                    const BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),

                boxShadow: [
                  BoxShadow(
                    color: Colors.green.shade200,
                    blurRadius: 15,
                  ),
                ],
              ),

              child: Column(
                children: [

                  Container(
                    padding:
                        const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.medication_rounded,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Mes Médicaments",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "${medicaments.length} médicament(s)",

                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ================= INPUT =================
            Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 18,
              ),

              child: Container(
                padding: const EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(22),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                    ),
                  ],
                ),

                child: Row(
                  children: [

                    Expanded(
                      child: TextField(
                        controller: controller,

                        decoration:
                            const InputDecoration(
                          border: InputBorder.none,

                          hintText:
                              "Ajouter un médicament...",

                          prefixIcon:
                              Icon(Icons.search),
                        ),
                      ),
                    ),

                    ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.green,

                        padding:
                            const EdgeInsets.all(14),

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  15),
                        ),
                      ),

                      onPressed:
                          ajouterMedicament,

                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ================= LIST =================
            Expanded(
              child: medicaments.isEmpty

                  ? Center(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,

                        children: [

                          Icon(
                            Icons.medication_outlined,
                            size: 90,
                            color: Colors.grey.shade400,
                          ),

                          const SizedBox(height: 15),

                          Text(
                            "Aucun médicament",

                            style: TextStyle(
                              fontSize: 20,
                              color:
                                  Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    )

                  : ListView.builder(
                      padding:
                          const EdgeInsets.all(18),

                      itemCount:
                          medicaments.length,

                      itemBuilder:
                          (context, index) {

                        return medicamentCard(
                          medicaments[index],
                          index,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

