import '../json_ld.dart';

/// Schema.org FAQPage structured data.
///
/// Shows expandable FAQ results directly in Google Search.
///
/// ```dart
/// FaqSchema(questions: [
///   FaqItem(
///     question: 'What is Flutter?',
///     answer: 'Flutter is a UI toolkit by Google...',
///   ),
///   FaqItem(
///     question: 'Is Flutter good for web?',
///     answer: 'Yes, Flutter Web supports...',
///   ),
/// ])
/// ```
///
/// See: https://schema.org/FAQPage
class FaqSchema extends JsonLdSchema {
  final List<FaqItem> questions;

  const FaqSchema({required this.questions});

  @override
  Map<String, dynamic> toMap() => {
    '@type': 'FAQPage',
    'mainEntity': questions.map((q) => q.toMap()).toList(),
  };
}

/// A single FAQ question-answer pair.
class FaqItem {
  final String question;
  final String answer;

  const FaqItem({required this.question, required this.answer});

  Map<String, dynamic> toMap() => {
    '@type': 'Question',
    'name': question,
    'acceptedAnswer': {'@type': 'Answer', 'text': answer},
  };
}
