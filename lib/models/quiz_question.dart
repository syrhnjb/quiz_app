class QuizQuestion{
  const QuizQuestion(this.question, this.answers);

  final String question;
  //Final  does not allow you to modify the list after it has been initialized.
  //allow to rearrange
  final List<String> answers;

  List<String> getShuffledAnswers(){
    final shuffledList = List.of(answers);
    shuffledList.shuffle();
    return shuffledList;

  }
}