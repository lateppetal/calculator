import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();

  String result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: num1,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Input Number 1',
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            TextField(
              controller: num2,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Input Number 2',
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  child: Text('+'),
                  onPressed: () {
                    setState(() {
                      result =
                          (double.parse(num1.text) + double.parse(num2.text))
                              .toString();
                    });
                  },
                ),
                ElevatedButton(
                  child: Text('-'),
                  onPressed: () {
                    setState(() {
                      result =
                          (double.parse(num1.text) - double.parse(num2.text))
                              .toString();
                    });
                  },
                ),
                ElevatedButton(
                  child: Text('*'),
                  onPressed: () {
                    setState(() {
                      result =
                          (double.parse(num1.text) * double.parse(num2.text))
                              .toString();
                    });
                  },
                ),
                ElevatedButton(
                  child: Text('/'),
                  onPressed: () {
                    setState(() {
                      result =
                          (double.parse(num1.text) / double.parse(num2.text))
                              .toString();
                    });
                  },
                ),
              ],
            ),

            SizedBox(height: 30),
            Text(
              "Result: $result",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
