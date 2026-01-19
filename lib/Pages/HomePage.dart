
import 'package:flutter/material.dart';

import '../Widgets/BoutonWidget.dart';
import 'CheckPage.dart';
import 'NewCardPage.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Image.asset("Assets/bg.png", fit: BoxFit.cover,),
          ),
          Positioned(
            top: 160,
              left: 10,
              right: 10,
              child: Container(
                child: Image.asset("Assets/logo.png", fit: BoxFit.contain,),
                height: 150,
                width: 150,
              )
          ),
          Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 20,),
                Text("Welcome to COMPANY_NAME's\nMember Card Management",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold
                  ),textAlign: TextAlign.center,
                ),
                SizedBox(height: 50,),
                ButtonWidget(
                  text: "Check Card",
                  color: Colors.black54,
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) => CheckPage()));

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Bouton check pressé !")),
                    );
                  },
                ),
                SizedBox(height: 20,),
                ButtonWidget(
                  text: "Create New Card",
                  color: Colors.black54,
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (BuildContext context) => NewCardPage()));

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Bouton new pressé !")),
                    );
                  },
                ),


              ],
            ),
          )
        ],
      ),
    );
  }
}