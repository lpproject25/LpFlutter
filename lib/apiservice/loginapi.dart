import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:lp/apiservice/registerapi.dart';

Dio dio = Dio();

Future<void> loginApi(Map<String, dynamic> data, BuildContext context) async {
  try {
    Response response = await dio.post('$baseUrl/login', data: data);
    print(response.data); // or response.statusCode

    if (response.statusCode == 200 || response.statusCode == 201) {
      // Navigator.pushReplacement(
      //   context,
      //   MaterialPageRoute(builder: (context) => homepage()),
      // );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login failed. Please try again.")),
      );
    }
  } catch (e) {
    print("Login error: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("An error occurred: ${e.toString()}")),
    );
  }
}
