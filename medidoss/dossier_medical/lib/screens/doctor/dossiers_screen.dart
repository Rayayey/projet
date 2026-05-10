import 'package:flutter/material.dart';
import '../../services/api_service.dart';

class DossiersScreen extends StatefulWidget {
  const DossiersScreen({super.key});

  @override
  State<DossiersScreen> createState() => _DossiersScreenState();
}

class _DossiersScreenState extends State<DossiersScreen> {
  List dossiers = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadDossiers();
  }

  Future<void> loadDossiers() async {
    try {
      var data = await ApiService.getDossiers();

      setState(() {
        dossiers = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  // ================= DELETE =================
  Future<void> deleteDossier(String id) async {
    String result = await ApiService.deleteDossier(id);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(result)),
    );

    loadDossiers();
  }

  // ================= UPDATE =================
  Future<void> editDossier(Map d) async {
    TextEditingController maladie =
        TextEditingController(text: d['maladie']);

    TextEditingController notes =
        TextEditingController(text: d['notes']);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),

        title: const Text(
          "Modifier dossier",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _field(
                maladie,
                "Maladie",
                Icons.coronavirus,
              ),

              const SizedBox(height: 15),

              _field(
                notes,
                "Notes",
                Icons.note_alt,
              ),
            ],
          ),
        ),

        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Annuler"),
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),

            onPressed: () async {
              String result =
                  await ApiService.updateDossier(
                id: d['id'].toString(),
                maladie: maladie.text,
                notes: notes.text,
              );

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(result)),
              );

              loadDossiers();
            },

            child: const Text("Sauvegarder"),
          ),
        ],
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      maxLines: label == "Notes" ? 4 : 1,

      decoration: InputDecoration(
        labelText: label,

        prefixIcon: Icon(icon),

        filled: true,
        fillColor: Colors.grey.shade100,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FF),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.blue,

        title: const Text(
          "📁 Dossiers Médicaux",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : dossiers.isEmpty
              ? const Center(
                  child: Text(
                    "Aucun dossier trouvé",
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: dossiers.length,

                  itemBuilder: (context, index) {
                    var d = dossiers[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 15),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius:
                            BorderRadius.circular(20),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),

                      child: Padding(
                        padding: const EdgeInsets.all(15),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 25,
                                  backgroundColor:
                                      Colors.blue.shade100,

                                  child: const Icon(
                                    Icons.folder,
                                    color: Colors.blue,
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: Text(
                                    d['maladie'] ?? "",
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 15),

                            Container(
                              padding:
                                  const EdgeInsets.all(12),

                              decoration: BoxDecoration(
                                color:
                                    Colors.grey.shade100,

                                borderRadius:
                                    BorderRadius.circular(
                                        12),
                              ),

                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [
                                  Text(
                                    "📝 Notes : ${d['notes']}",
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    "🆔 Patient ID : ${d['patient_id']}",
                                  ),

                                  const SizedBox(height: 8),

                                  Text(
                                    "📅 Date : ${d['created_at']}",
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 15),

                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.end,

                              children: [
                                ElevatedButton.icon(
                                  style:
                                      ElevatedButton
                                          .styleFrom(
                                    backgroundColor:
                                        Colors.orange,

                                    shape:
                                        RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius
                                              .circular(
                                                  12),
                                    ),
                                  ),

                                  onPressed: () =>
                                      editDossier(d),

                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.white,
                                  ),

                                  label: const Text(
                                    "Modifier",
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 10),

                                ElevatedButton.icon(
                                  style:
                                      ElevatedButton
                                          .styleFrom(
                                    backgroundColor:
                                        Colors.red,

                                    shape:
                                        RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius
                                              .circular(
                                                  12),
                                    ),
                                  ),

                                  onPressed: () =>
                                      deleteDossier(
                                    d['id'].toString(),
                                  ),

                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.white,
                                  ),

                                  label: const Text(
                                    "Supprimer",
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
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