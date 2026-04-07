import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Lab 2 Flutter")),
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Text(
                  "I'm in a Coloum and Centered. The below is a row",
                  style: TextStyle(fontSize: 24),
                ),

                SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      width: 50,
                      height: 50,
                      color: Colors.red,
                    ),
                    Container(
                      padding: EdgeInsets.all(10),
                      width: 50,
                      height: 50,
                      color: Colors.green,
                    ),
                    Container(
                      padding: EdgeInsets.all(10),
                      width: 50,
                      height: 50,
                      color: Colors.blue,
                    ),
                  ],
                ),

                SizedBox(height: 20),

                Stack(
                  alignment: Alignment.topLeft,
                  children: [
                    Container(
                      width: 150,
                      height: 100,
                      color: Colors.yellow,
                    ),
                    Text("Stack Text"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}