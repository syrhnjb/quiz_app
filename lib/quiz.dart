//import 'package:material_ui/material_ui.dart';
import 'package:flutter/material.dart';


class Quiz extends StatelessWidget{
  Quiz({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration( 
            gradient: LinearGradient( 
              colors: [Colors.blue, Color.fromARGB(255,0, 61,157)],
            begin:Alignment.topCenter,
            end: Alignment.bottomCenter,
            )
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,              
              children: [
                //Starting page image 
                Image.asset( 
                'assets/quiz-logo.png',
                width:300,
                ),
                const SizedBox(height: 30),
                const Text(
                  "Flutter Quiz App",
                  style: TextStyle(color: Colors.white)
                  ),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(width:2, color: Colors.white),
                ),
                icon: const Icon(Icons.arrow_right_alt),
                label: const Text ("Start Quiz",),
                iconAlignment: IconAlignment.end,
                ),          
              ],
            ),
          ),
        )
      ),
    );
  }
}