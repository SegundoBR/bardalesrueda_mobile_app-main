import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mobile_app/domain/exceptions/exceptions.dart';
import 'package:mobile_app/domain/repositories/questions_repository.dart';

part 'reinforcement_state.dart';

class ReinforcementExamItem extends Equatable {
  const ReinforcementExamItem({
    required this.id,
    required this.title,
    required this.description,
    required this.topicName,
    required this.difficulty,
  });

  final String id;
  final String title;
  final String description;
  final String topicName;
  final String difficulty;

  factory ReinforcementExamItem.fromMap(Map<String, dynamic> map) {
    final topic = map['topic'] as Map<String, dynamic>?;
    return ReinforcementExamItem(
      id: map['id']?.toString() ?? '',
      title: map['title']?.toString() ?? '',
      description: map['description']?.toString() ?? '',
      topicName: topic?['name']?.toString() ?? '',
      difficulty: map['difficulty']?.toString() ?? '',
    );
  }

  @override
  List<Object?> get props => [id, title, description, topicName, difficulty];
}

class ReinforcementCubit extends Cubit<ReinforcementState> {
  ReinforcementCubit(this._questionsRepository)
    : super(const ReinforcementState());

  final QuestionsRepository _questionsRepository;

  Future<void> getExams() async {
    emit(state.copyWith(status: StatusPage.loading));

    final response = await _questionsRepository.getRecommendedActivities();

    response.fold(
      (_) => emit(state.copyWith(status: StatusPage.error)),
      (data) {
        final rawList = (data['exams'] as List?) ?? const [];
        final exams = rawList
            .whereType<Map<String, dynamic>>()
            .map(ReinforcementExamItem.fromMap)
            .where((exam) => exam.id.isNotEmpty)
            .toList();

        emit(
          state.copyWith(
            status: exams.isEmpty ? StatusPage.empty : StatusPage.success,
            exams: exams,
          ),
        );
      },
    );
  }
}
