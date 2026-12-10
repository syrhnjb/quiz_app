//import 'package:material_ui/material_ui.dart';
import 'package:flutter/material.dart';
import 'package:quiz_app/questions_screen.dart';
import 'package:quiz_app/start_screen.dart';


class Quiz extends StatefulWidget{
  Quiz({super.key});

  @override
  State<StatefulWidget> createState(){
    return _QuizState();
  }

}

class _QuizState extends State<Quiz>{
  var activeScreen = 'start-screen';

  void switchScreen(){
    setState((){ 
      activeScreen = 'questions-screen';
    });
  }

  @override
  Widget build(BuildContext context){
    Widget currentScreen = StartScreen(switchScreen);

    if (activeScreen == 'questions-screen'){
      currentScreen = QuestionsScreen();
    }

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
          child: currentScreen,
        ),
      ),
    );
  }
}