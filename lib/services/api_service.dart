import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/doctors.dart';

class ApiService {
  static const String apiUrl = "https://my.api.mockaroo.com/doctors.json?key=d8254e90";

  Future<List<Doctor>> fetchDoctors() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      List<dynamic> body = json.decode(response.body);
      return body.map((item) => Doctor.fromJson(item)).toList();
    } else {
      throw Exception('Data fetch issue ! ');
    }
  }
}