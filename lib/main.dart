import 'package:flutter/material.dart';
import 'screen2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FirstPage(),
    );
  }
}

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 40),
          Center(
            child: Image.asset(
              "lib/image/f1.png",
              width: 200,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "دعم وتمكين لمستقبل افضل لفئاتنا الخاصه",
            style: TextStyle(color: Colors.pink),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Image.asset(
            "lib/image/f2.png",
            width: 200,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 40),
          SizedBox(
            width: 250,
            height: 50,
            child: ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Colors.pink),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Screen2(),
                  ),
                );
              },
              child: Text(
                "دعنا نبدا",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
