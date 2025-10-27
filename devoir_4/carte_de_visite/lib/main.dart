import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CarteDeVisite(),
    );
  }
}

class CarteDeVisite extends StatelessWidget {
  const CarteDeVisite({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 50, color: Colors.teal),
            ),

            SizedBox(height: 20),

            Text(
              'Samuel K. GAËTAN',
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: 'Pacifico',
              ),
            ),

            Text(
              'Ingénieur en informatique',
              style: TextStyle(
                fontSize: 20,
                color: Colors.teal.shade100,
                letterSpacing: 2.5,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(
              width: 150,
              height: 20,
              child: Divider(color: Colors.teal.shade100),
            ),

            Card(
              margin: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
              child: ListTile(
                leading: Icon(Icons.phone, color: Colors.teal),
                title: Text(
                  '+589 3803 0260',
                  style: TextStyle(color: Colors.teal.shade900, fontSize: 15),
                ),
              ),
            ),

            Card(
              margin: EdgeInsets.symmetric(vertical: 10, horizontal: 25),
              child: ListTile(
                leading: Icon(Icons.email, color: Colors.teal),
                title: Text(
                  'samuelgaetan6969@gmail.com',
                  style: TextStyle(color: Colors.teal.shade900, fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
