import 'dart:convert';

class LearningUnit {
  final String id;
  final String title;
  final String description;
  final int orderIndex;
  final bool isLocked;

  const LearningUnit({
    required this.id,
    required this.title,
    required this.description,
    required this.orderIndex,
    this.isLocked = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'order_index': orderIndex,
        'is_locked': isLocked ? 1 : 0,
      };

  factory LearningUnit.fromMap(Map<String, dynamic> map) => LearningUnit(
        id: map['id'] as String,
        title: map['title'] as String,
        description: map['description'] as String,
        orderIndex: map['order_index'] as int,
        isLocked: (map['is_locked'] as int? ?? 0) == 1,
      );
}

class LearningLesson {
  final String id;
  final String unitId;
  final String title;
  final String description;
  final String learningObjective;
  final String microLearningContent;
  final int orderIndex;
  final int estimatedDuration; // minutes
  final int xpReward;

  const LearningLesson({
    required this.id,
    required this.unitId,
    required this.title,
    required this.description,
    required this.learningObjective,
    required this.microLearningContent,
    required this.orderIndex,
    required this.estimatedDuration,
    required this.xpReward,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'unit_id': unitId,
        'title': title,
        'description': description,
        'learning_objective': learningObjective,
        'micro_learning_content': microLearningContent,
        'order_index': orderIndex,
        'estimated_duration': estimatedDuration,
        'xp_reward': xpReward,
      };

  factory LearningLesson.fromMap(Map<String, dynamic> map) => LearningLesson(
        id: map['id'] as String,
        unitId: map['unit_id'] as String,
        title: map['title'] as String,
        description: map['description'] as String,
        learningObjective: (map['learning_objective'] as String?) ?? '',
        microLearningContent: (map['micro_learning_content'] as String?) ?? '',
        orderIndex: map['order_index'] as int,
        estimatedDuration: map['estimated_duration'] as int,
        xpReward: map['xp_reward'] as int,
      );
}

class QuestionOption {
  final String id;
  final String questionId;
  final String optionText;
  final bool isCorrect;

  const QuestionOption({
    required this.id,
    required this.questionId,
    required this.optionText,
    required this.isCorrect,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'question_id': questionId,
        'option_text': optionText,
        'is_correct': isCorrect ? 1 : 0,
      };

  factory QuestionOption.fromMap(Map<String, dynamic> map) => QuestionOption(
        id: map['id'] as String,
        questionId: map['question_id'] as String,
        optionText: map['option_text'] as String,
        isCorrect: (map['is_correct'] as int? ?? 0) == 1,
      );
}

class LessonQuestion {
  final String id;
  final String lessonId;
  final String questionType; // 'multiple_choice', 'fill_blank_select', 'fill_blank_typing'
  final String questionText;
  final String explanation;
  final String correctAnswer;
  final List<String> acceptedAnswers;
  final int orderIndex;
  final List<QuestionOption> options;

  const LessonQuestion({
    required this.id,
    required this.lessonId,
    required this.questionType,
    required this.questionText,
    required this.explanation,
    required this.correctAnswer,
    this.acceptedAnswers = const [],
    required this.orderIndex,
    this.options = const [],
  });

  /// Normalizes user input for Fill-in-the-Blank Typing evaluation
  static String normalizeAnswer(String input) {
    return input.toLowerCase().trim().replaceAll(RegExp(r'\s+'), ' ');
  }

  bool evaluateTypingAnswer(String userInput) {
    final normalizedInput = normalizeAnswer(userInput);
    if (normalizedInput.isEmpty) return false;
    if (normalizeAnswer(correctAnswer) == normalizedInput) return true;
    for (final accepted in acceptedAnswers) {
      if (normalizeAnswer(accepted) == normalizedInput) return true;
    }
    return false;
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'lesson_id': lessonId,
        'question_type': questionType,
        'question_text': questionText,
        'explanation': explanation,
        'correct_answer': correctAnswer,
        'accepted_answers': jsonEncode(acceptedAnswers),
        'order_index': orderIndex,
      };

  factory LessonQuestion.fromMap(
    Map<String, dynamic> map, {
    List<QuestionOption> options = const [],
  }) {
    List<String> accepted = [];
    final rawAccepted = map['accepted_answers'] as String?;
    if (rawAccepted != null && rawAccepted.isNotEmpty) {
      try {
        accepted = (jsonDecode(rawAccepted) as List).map((e) => e.toString()).toList();
      } catch (_) {}
    }

    return LessonQuestion(
      id: map['id'] as String,
      lessonId: map['lesson_id'] as String,
      questionType: map['question_type'] as String,
      questionText: map['question_text'] as String,
      explanation: map['explanation'] as String,
      correctAnswer: map['correct_answer'] as String,
      acceptedAnswers: accepted,
      orderIndex: map['order_index'] as int,
      options: options,
    );
  }
}

class SpeakingExercise {
  final String id;
  final String lessonId;
  final String title;
  final String instruction;
  final String scenario;
  final int preparationDuration; // seconds
  final int targetDuration; // seconds
  final String evaluationRubric;

  const SpeakingExercise({
    required this.id,
    required this.lessonId,
    required this.title,
    required this.instruction,
    required this.scenario,
    required this.preparationDuration,
    required this.targetDuration,
    required this.evaluationRubric,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'lesson_id': lessonId,
        'title': title,
        'instruction': instruction,
        'scenario': scenario,
        'preparation_duration': preparationDuration,
        'target_duration': targetDuration,
        'evaluation_rubric': evaluationRubric,
      };

  factory SpeakingExercise.fromMap(Map<String, dynamic> map) => SpeakingExercise(
        id: map['id'] as String,
        lessonId: map['lesson_id'] as String,
        title: map['title'] as String,
        instruction: map['instruction'] as String,
        scenario: map['scenario'] as String,
        preparationDuration: map['preparation_duration'] as int,
        targetDuration: map['target_duration'] as int,
        evaluationRubric: map['evaluation_rubric'] as String,
      );
}

class LessonProgress {
  final String id;
  final String lessonId;
  final String status; // 'locked', 'unlocked', 'in_progress', 'completed'
  final double? quizScore;
  final double? practiceScore;
  final DateTime? completedAt;
  final int xpEarned;

  const LessonProgress({
    required this.id,
    required this.lessonId,
    required this.status,
    this.quizScore,
    this.practiceScore,
    this.completedAt,
    this.xpEarned = 0,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'lesson_id': lessonId,
        'status': status,
        'quiz_score': quizScore,
        'practice_score': practiceScore,
        'completed_at': completedAt?.toIso8601String(),
        'xp_earned': xpEarned,
      };

  factory LessonProgress.fromMap(Map<String, dynamic> map) => LessonProgress(
        id: map['id'] as String,
        lessonId: map['lesson_id'] as String,
        status: map['status'] as String,
        quizScore: (map['quiz_score'] as num?)?.toDouble(),
        practiceScore: (map['practice_score'] as num?)?.toDouble(),
        completedAt: map['completed_at'] != null
            ? DateTime.tryParse(map['completed_at'] as String)
            : null,
        xpEarned: (map['xp_earned'] as int?) ?? 0,
      );
}

class QuestionAttempt {
  final String id;
  final String questionId;
  final String userAnswer;
  final bool isCorrect;
  final int attemptNumber;
  final DateTime createdAt;

  const QuestionAttempt({
    required this.id,
    required this.questionId,
    required this.userAnswer,
    required this.isCorrect,
    required this.attemptNumber,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'question_id': questionId,
        'user_answer': userAnswer,
        'is_correct': isCorrect ? 1 : 0,
        'attempt_number': attemptNumber,
        'created_at': createdAt.toIso8601String(),
      };
}

class ExerciseResult {
  final String id;
  final String exerciseId;
  final String recordingSessionId;
  final String evaluationResultJson;
  final DateTime createdAt;

  const ExerciseResult({
    required this.id,
    required this.exerciseId,
    required this.recordingSessionId,
    required this.evaluationResultJson,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'exercise_id': exerciseId,
        'recording_session_id': recordingSessionId,
        'evaluation_result': evaluationResultJson,
        'created_at': createdAt.toIso8601String(),
      };
}

class AcademyStats {
  final int totalXp;
  final int completedLessons;
  final int totalLessons;
  final int completedUnits;
  final int totalUnits;

  const AcademyStats({
    this.totalXp = 0,
    this.completedLessons = 0,
    this.totalLessons = 0,
    this.completedUnits = 0,
    this.totalUnits = 8,
  });

  double get overallProgress =>
      totalLessons > 0 ? (completedLessons / totalLessons).clamp(0.0, 1.0) : 0.0;
}

