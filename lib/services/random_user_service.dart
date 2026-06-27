import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/random_user.dart';

class RandomUserService {

  Future<List<RandomUser>> getUsers() async {

    final response = await http.get(
      Uri.parse("https://randomuser.me/api/?results=100"),
    );

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      List users = data["results"];

      return users
          .map((user) => RandomUser.fromJson(user))
          .toList();

    } else {

      throw Exception("Error al cargar usuarios");

    }
  }
}