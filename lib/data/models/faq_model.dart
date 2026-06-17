class FaqModel {
  final String question;
  final String answer;
  final String category;

  const FaqModel({
    required this.question,
    required this.answer,
    this.category = 'Umum',
  });
}
