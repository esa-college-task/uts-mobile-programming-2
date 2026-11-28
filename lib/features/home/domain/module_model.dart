enum StudyCategory {
  twk('TWK', 'Wawasan Kebangsaan', 'assets/images/thumb_twk.png'),
  tiu('TIU', 'Intelegensi Umum', 'assets/images/thumb_tiu.png'),
  tkp('TKP', 'Karakteristik Pribadi', 'assets/images/thumb_tkp.png');

  const StudyCategory(this.code, this.fullName, this.assetPath);

  final String code;
  final String fullName;
  final String assetPath;
}

enum StudyFilter {
  all('Semua'),
  twk('TWK'),
  tiu('TIU'),
  tkp('TKP'),
  favorites('Favorit');

  const StudyFilter(this.label);

  final String label;
}

enum ModuleViewMode { list, grid }

class QuickQuiz {
  const QuickQuiz({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class StudyModule {
  const StudyModule({
    required this.id,
    required this.category,
    required this.topicTag,
    required this.title,
    required this.summary,
    required this.durationMinutes,
    required this.notes,
    required this.quiz,
    this.isDone = false,
    this.isFavorite = false,
  });

  final String id;
  final StudyCategory category;
  final String topicTag;
  final String title;
  final String summary;
  final int durationMinutes;
  final List<String> notes;
  final QuickQuiz quiz;
  final bool isDone;
  final bool isFavorite;

  int get pointsCount => notes.length;

  StudyModule copyWith({bool? isDone, bool? isFavorite}) {
    return StudyModule(
      id: id,
      category: category,
      topicTag: topicTag,
      title: title,
      summary: summary,
      durationMinutes: durationMinutes,
      notes: notes,
      quiz: quiz,
      isDone: isDone ?? this.isDone,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
