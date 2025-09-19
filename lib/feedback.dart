import 'package:flutter/material.dart';

class Feedback1 extends StatelessWidget {
  const Feedback1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        title: Text("FeedBack"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: "FeedBack",
                border: OutlineInputBorder(),
              ),
            ),
            ElevatedButton(onPressed: (){}, child: Text("Submit"))
          ],
        ),
      )
    );
  }
}