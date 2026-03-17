import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int counter = 4;

  void incrementCounter() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD6D2D7),
      appBar: AppBar(
        title: Text("My First App"),
        backgroundColor: Color(0xFFD8B273),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          SizedBox(height: 20),

          // IMAGE CARD
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.all(15),
            color: Color(0xFFA9C7D8),
            child: Image.network(
              'https://picsum.photos/400', // ganti dengan gambar kamu
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          SizedBox(height: 15),

          // TEXT BUTTON STYLE
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.all(15),
            color: Color(0xFFD28C9F),
            child: Text(
              "What image is that",
              style: TextStyle(fontSize: 16),
            ),
          ),

          SizedBox(height: 15),

          // CATEGORY BUTTONS
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.symmetric(vertical: 15),
            color: Color(0xFFE6DB9C),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildCategory(Icons.home, "Food"),
                buildCategory(Icons.landscape, "Scenery"),
                buildCategory(Icons.people, "People"),
              ],
            ),
          ),

          SizedBox(height: 15),

          // COUNTER SECTION
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.all(15),
            color: Color(0xFFA7C6CF),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Counter here: $counter",
                  style: TextStyle(fontSize: 16),
                ),
                GestureDetector(
                  onTap: incrementCounter,
                  child: Container(
                    padding: EdgeInsets.all(15),
                    color: Color(0xFF7FB7C2),
                    child: Icon(Icons.add),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCategory(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon),
        SizedBox(height: 5),
        Text(text),
      ],
    );
  }
}