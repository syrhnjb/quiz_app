import 'package:material_ui/material_ui.dart';

class StartScreen extends StatelessWidget {
  StartScreen(this.startQuiz,{super.key}); //constructor

  final void Function() startQuiz;


  @override
  Widget build(BuildContext context){ //Build Function
    return Center(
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

                //Button tostart the quiz
                OutlinedButton.icon(
                  
                onPressed: () {
                  startQuiz();
                },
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
          );
 }
}