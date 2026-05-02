import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:uts_mobile/models/model_masakan.dart';

class ApiService {
  static const String urlMasakan = "https://www.themealdb.com/api/json/v1/1/categories.php";

  static Future<List<ModelMasakan>> fetchDataMasakan() async {
  final response = await http.get(Uri.parse(urlMasakan));

  if (response.statusCode == 200) {
    List jsonData = jsonDecode(response.body);
    return jsonData.take(50)
        .map((e) => ModelMasakan.fromJson(e))
        .toList();
  }else{
  throw Exception("Gagal Mengambil Data");
  }
  }


}