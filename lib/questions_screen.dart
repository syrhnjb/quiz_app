import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quiz_app/answer_button.dart';

class QuestionsScreen extends StatefulWidget{
  QuestionsScreen({super.key});

  @override
  State<QuestionsScreen> createState(){
    return _QuestionsScreenState();
  }
}

class _QuestionsScreenState extends State<QuestionsScreen>{

  @override
  Widget build(BuildContext context){
    final currentQuestion = "Question1";
    
    return Center( 
     child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
      Text(currentQuestion, style: GoogleFonts.lato
      (color: Colors.white, 
      fontSize:24, 
      fontWeight: FontWeight.bold),
      ),
      AnswerButton(
        answerText: "Answer A",
      onTap: () {},
      ),
     ],
     )
    );
  }
}