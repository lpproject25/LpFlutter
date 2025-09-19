import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:lp/login.dart';

Dio dio = Dio();
String baseUrl = 'http://192.168.1.134:5000';
Future<void> regApi(data,context) async {
  try { 
    Response response = await dio.post('$baseUrl/registerr',data: data);

    print(response);
    // print(response.statuscode);
    if(response.statusCode == 200 || response.statusCode == 201) {
      Navigator.push(
       context,
       MaterialPageRoute(
        builder: (context) => Login(),
       ));
    } else {
      throw Exception('failed to get');
    } 
  } catch (e) {
    print(e.toString());
  }
}