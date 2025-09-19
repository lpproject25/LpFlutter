import 'package:flutter/material.dart';

class Complaint extends StatelessWidget {
  const Complaint({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: Text("ComplaintPage"),
        centerTitle: true,
      ),body: Padding(padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: "complaint",
              border: OutlineInputBorder(),
            ),),
            ElevatedButton(onPressed: (){}, child: Text("Submit"))
        ],
      ),)
    );
  }
}