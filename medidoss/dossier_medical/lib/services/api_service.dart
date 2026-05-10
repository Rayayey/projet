import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  // ⚠️ FIX IMPORTANT : URL correcte (sans lien markdown)
  static const String baseUrl =
      "http://192.168.0.178/medical_api/";

  // ================= LOGIN =================
  static Future<dynamic> login(String email, String password) async {
    var res = await http.post(
      Uri.parse("${baseUrl}login.php"),
      body: {
        "email": email,
        "password": password,
      },
    );

    try {
      return jsonDecode(res.body);
    } catch (e) {
      return {
        "status": "error",
        "message": "Réponse serveur invalide"
      };
    }
  }

  // ================= REGISTER =================
  static Future<dynamic> register(
      String name, String email, String password) async {
    var res = await http.post(
      Uri.parse("${baseUrl}register.php"),
      body: {
        "name": name,
        "email": email,
        "password": password,
      },
    );

    try {
      return jsonDecode(res.body);
    } catch (e) {
      return {
        "status": "error",
        "message": "Erreur serveur"
      };
    }
  }

  // ================= PATIENTS =================
  static Future<List> getPatients() async {
    var res = await http.get(
      Uri.parse("${baseUrl}get_patients.php"),
    );
    return jsonDecode(res.body);
  }

  static Future<String> deletePatient(String id) async {
    var res = await http.post(
      Uri.parse("${baseUrl}delete_patient.php"),
      body: {"id": id},
    );
    return res.body;
  }

  static Future<String> saveProfile({
    required String name,
    required String age,
    required String blood,
    required String allergy,
    required String phone,
    required String maladie,
  }) async {
    var res = await http.post(
      Uri.parse("${baseUrl}save_patient.php"),
      body: {
        "name": name,
        "age": age,
        "blood": blood,
        "allergy": allergy,
        "phone": phone,
        "maladie": maladie,
      },
    );
    return res.body;
  }

  // ================= DOSSIER =================
  static Future<List> getDossiers() async {
    var res = await http.get(
      Uri.parse("${baseUrl}get_dossiers.php"),
    );
    return jsonDecode(res.body);
  }

  static Future<String> saveDossier({
    required String patientId,
    required String maladie,
    required String notes,
  }) async {
    var res = await http.post(
      Uri.parse("${baseUrl}save_dossier.php"),
      body: {
        "patient_id": patientId,
        "maladie": maladie,
        "notes": notes,
      },
    );
    return res.body;
  }

  static Future<String> updateDossier({
    required String id,
    required String maladie,
    required String notes,
  }) async {
    var res = await http.post(
      Uri.parse("${baseUrl}update_dossier.php"),
      body: {
        "id": id,
        "maladie": maladie,
        "notes": notes,
      },
    );
    return res.body;
  }

  static Future<String> deleteDossier(String id) async {
    var res = await http.post(
      Uri.parse("${baseUrl}delete_dossier.php"),
      body: {"id": id},
    );
    return res.body;
  }

  // ================= PRESCRIPTION =================
  static Future<String> savePrescription({
    required String patientId,
    required String medicaments,
    required String dose,
    required String nbr,
    required String description,
  }) async {
    var res = await http.post(
      Uri.parse("${baseUrl}save_prescription.php"),
      body: {
        "patient_id": patientId,
        "medicaments": medicaments,
        "dose": dose,
        "nbr_fois_par_jour": nbr,
        "description": description,
      },
    );
    return res.body;
  }
}