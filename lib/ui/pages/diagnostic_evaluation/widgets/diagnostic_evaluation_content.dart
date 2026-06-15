import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app/domain/exceptions/status_page_value.dart';
import 'package:mobile_app/domain/models/questions/question_entity_model.dart';
import 'package:mobile_app/domain/models/user/user_entity_model.dart';
import 'package:mobile_app/domain/repositories/questions_repository.dart';
import 'package:mobile_app/ui/core/services/voice_service.dart';
import 'package:mobile_app/ui/pages/diagnostic_evaluation/cubit/diagnostic_evaluation_cubit.dart';
import 'package:mobile_app/ui/pages/diagnostic_evaluation/widgets/components/answer_row.dart';
import 'package:mobile_app/ui/pages/diagnostic_evaluation/widgets/components/audio_panel_mock.dart';
import 'package:mobile_app/ui/pages/diagnostic_evaluation/widgets/components/diagnostic_header.dart';
import 'package:mobile_app/ui/pages/diagnostic_evaluation/widgets/components/instruction_card.dart';
import 'package:mobile_app/ui/pages/diagnostic_evaluation/widgets/components/question_hero_card.dart';
import 'package:mobile_app/ui/widgets/empty_view.dart';
import 'package:mobile_app/ui/widgets/status_widget.dart';

import '../../diagnostic_evaluation_result/view/diagnostic_evaluation_result_view.dart';
import 'package:mobile_app/ui/core/services/voice_recognition_service.dart';

class DiagnosticEvaluationContent extends StatelessWidget {
  const DiagnosticEvaluationContent({super.key, this.user, this.examId});

  final UserEntityModel? user;
  final String? examId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DiagnosticEvaluationCubit, DiagnosticEvaluationState>(
      builder: (context, state) {
        return _DiagnosticQuestionsPager(
          user: user,
          questions: state.questions,
          status: state.status,
          examId: examId,
        );
      },
    );
  }
}

class _DiagnosticQuestionsPager extends StatefulWidget {
  const _DiagnosticQuestionsPager({
    this.user,
    required this.questions,
    required this.status,
    this.examId,
  });

  final UserEntityModel? user;
  final List<QuestionEntityModel> questions;
  final StatusPage status;
  final String? examId;

  @override
  State<_DiagnosticQuestionsPager> createState() =>
      _DiagnosticQuestionsPagerState();
}

class _DiagnosticQuestionsPagerState extends State<_DiagnosticQuestionsPager>
    with SingleTickerProviderStateMixin {



  late final PageController _pageController;
  late final AnimationController _swipeController;
  late final QuestionsRepository _questionsRepository;
  late final VoiceService _voiceService;
  late final VoiceRecognitionService _voiceRecognitionService;
  int _currentPage = 0;
  int _speechSequence = 0;
  int _announcedQuestionIndex = -1;
  bool _isSubmitting = false;
  bool _isProcessingSpeech = false;
  final Map<int, String> _selectedAnswers = <int, String>{};

  @override
  void initState() {
    super.initState();
    _questionsRepository = context.read<QuestionsRepository>();
    _voiceService = context.read<VoiceService>();
    //_voiceRecognitionService = VoiceRecognitionService();
    //_voiceRecognitionService.initialize();

    Future<void> _initVoiceRecognition() async {
      final available = await _voiceRecognitionService.initialize();

      print("Speech disponible: $available");

      if (!available) {
        await _voiceService.speak(
          "No se pudo activar el reconocimiento de voz",
        );
      }
    }
    _voiceRecognitionService = VoiceRecognitionService();
    _initVoiceRecognition();
    _voiceService.addListener(_handleVoiceStateChanged);

    _pageController = PageController();
    _swipeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || widget.questions.isEmpty) {
        return;
      }

      unawaited(_announceCurrentQuestion(force: true));
    });
  }

  @override
  void didUpdateWidget(covariant _DiagnosticQuestionsPager oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.questions.length != widget.questions.length) {
      _selectedAnswers.clear();
      _currentPage = 0;
      _announcedQuestionIndex = -1;
      if (_pageController.hasClients) {
        _pageController.jumpToPage(0);
      } else {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted || !_pageController.hasClients) {
            return;
          }
          _pageController.jumpToPage(0);
        });
      }

      if (widget.questions.isNotEmpty) {
        unawaited(_announceCurrentQuestion(force: true));
      }
    }
  }

  @override
  void dispose() {
    _speechSequence++;
    _voiceService.removeListener(_handleVoiceStateChanged);
    unawaited(_voiceService.stop());
    unawaited(_voiceRecognitionService.stop());
    _pageController.dispose();
    _swipeController.dispose();
    super.dispose();
  }

  void _handleVoiceStateChanged() {
    if (!mounted) {
      return;
    }

    setState(() {});
  }


  Future<void> _startListeningForAnswer() async {
    if (_isProcessingSpeech) return;

    await _voiceRecognitionService.listen((text) async {
      print("RECONOCIDO => $text");
      if (!mounted || _isProcessingSpeech) return;

      final normalizedText = text.toLowerCase().trim();

      if (normalizedText.contains('izquierda')) {
        _isProcessingSpeech = true; // Cerramos el cerrojo inmediatamente
        await _voiceRecognitionService.stop(); // Apagamos el micrófono primero

        await _voiceService.speak('Respuesta izquierda seleccionada');
        await _onAnswerSelected('left');

        _isProcessingSpeech = false; // Liberamos para la siguiente pregunta
        return;
      }

      if (normalizedText.contains('derecha')) {
        _isProcessingSpeech = true; // Cerramos el cerrojo inmediatamente
        await _voiceRecognitionService.stop(); // Apagamos el micrófono primero

        await _voiceService.speak('Respuesta derecha seleccionada');
        await _onAnswerSelected('right');

        _isProcessingSpeech = false; // Liberamos para la siguiente pregunta
        return;
      }

      if (normalizedText.contains('repetir')) {
        _isProcessingSpeech = true;
        await _voiceRecognitionService.stop();

        await _repeatCurrentQuestion();

        // Esperamos que termine de hablar antes de volver a encender el micrófono
        await Future.delayed(const Duration(milliseconds: 300));

        _isProcessingSpeech = false;
        unawaited(_startListeningForAnswer());
        return;
      }
    });
  }



  Future<void> _announceCurrentQuestion({bool force = false}) async {
    if (widget.questions.isEmpty || _currentPage >= widget.questions.length) {
      return;
    }

    if (!force && _announcedQuestionIndex == _currentPage) {
      return;
    }

    _announcedQuestionIndex = _currentPage;
    final question = widget.questions[_currentPage];
    final sequence = ++_speechSequence;

    await _voiceService.stop();

    if (!mounted || sequence != _speechSequence) {
      return;
    }
    await _voiceService.speak(question.spokenInstruction);

    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    await _voiceService.speak(question.spokenQuestion);

    if (!mounted || sequence != _speechSequence) {
      return;
    }

    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    await _voiceService.speak(
        "También puede responder diciendo izquierda o derecha"
    );

    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    await _startListeningForAnswer();

    if (!mounted || sequence != _speechSequence) {
      return;
    }

  }

  Future<void> _repeatCurrentQuestion() async {
    if (widget.questions.isEmpty ||
        _currentPage >= widget.questions.length) {
      return;
    }

    final question = widget.questions[_currentPage];
    final sequence = ++_speechSequence;

    await _voiceService.stop();

    if (!mounted || sequence != _speechSequence) {
      return;
    }

    await _voiceService.speak(
        "Escuche nuevamente la pregunta."
    );

    await _voiceService.speak(
      question.spokenQuestion,
    );

    if (!mounted) return;

    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    await _startListeningForAnswer();
  }

  Future<void> _onAnswerSelected(String answer) async {
    await _voiceRecognitionService.stop();
    if (widget.questions.isEmpty ||
        _currentPage >= widget.questions.length ||
        _isSubmitting) {
      return;
    }

    final isLast = _currentPage == widget.questions.length - 1;

    setState(() {
      _selectedAnswers[_currentPage] = answer;
    });

    if (!isLast) {
      await _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeInOut,
      );
      return;
    }

    // Last question answered — submit all answers and get final score.
    setState(() => _isSubmitting = true);
    await _voiceService.stop();

    // Build the answers list for the batch endpoint.
    final answers = <Map<String, String>>[];
    for (var i = 0; i < widget.questions.length; i++) {
      final q = widget.questions[i];
      final sel = _selectedAnswers[i];
      if (sel == null) continue;
      final optionId = sel == 'left' ? q.leftOptionId : q.rightOptionId;
      answers.add({'question_id': q.id, 'selected_option_id': optionId});
    }

    final resultResponse = await _questionsRepository.submitBatch(
      examId: widget.examId,
      answers: answers,
    );

    if (!mounted) return;

    var score = 0;
    var total = widget.questions.length;
    resultResponse.fold((_) => null, (r) {
      score = r.score;
      total = r.totalQuestions > 0 ? r.totalQuestions : total;
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) =>
            DiagnosticEvaluationResultView(score: score, totalQuestions: total),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final isCompact =
        mediaQuery.size.height < 700 || mediaQuery.size.shortestSide < 360;
    final sidePadding = isCompact ? 12.0 : 16.0;
    final topPadding = isCompact ? 8.0 : 10.0;
    final bottomPadding = isCompact ? 10.0 : 14.0;
    final spacing = isCompact ? 10.0 : 14.0;

    return Column(
      children: [
        DiagnosticHeader(),

        Expanded(
          child: StatusWidget(
            status: widget.status,
            childEmpty: EmptyView(
              title: 'No se encontraron preguntas',
              subtitle:
                  'Parece que no hay preguntas disponibles en este momento.',
              icon: Icons.question_mark_rounded,
            ),
            child: PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.questions.length,
              onPageChanged: (value) {
                setState(() => _currentPage = value);
                unawaited(_announceCurrentQuestion());
              },
              itemBuilder: (context, index) {
                final question = widget.questions[index];
                final leftOption = question.leftOption;
                final rightOption = question.rightOption;
                final selected = _selectedAnswers[index];
                final progress = (index + 1) / widget.questions.length;

                return Padding(
                  padding: EdgeInsets.fromLTRB(
                    sidePadding,
                    topPadding,
                    sidePadding,
                    bottomPadding,
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Column(
                          spacing: spacing,
                          children: [
                            QuestionHeroCard(
                              progress: progress,
                              questionIndex: index + 1,
                              totalQuestions: widget.questions.length,
                              question: question.question,
                              leftOption: leftOption,
                              rightOption: rightOption,
                            ),

                            AudioPanelMock(
                              onReplayQuestion: _repeatCurrentQuestion,
                              isSpeaking: _voiceService.isSpeaking,
                            ),

                            InstructionCard(animation: _swipeController),
                          ],
                        ),
                      ),

                      SizedBox(height: spacing),

                      Align(
                        alignment: Alignment.bottomCenter,
                        child: AnswerRow(
                          leftLabel: leftOption,
                          rightLabel: rightOption,
                          selected: selected,
                          onAnswerSelected: _onAnswerSelected,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}


