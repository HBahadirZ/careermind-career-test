import 'dart:async';

import 'package:flutter/material.dart';

import '../app_state.dart';
import '../constants/app_colors.dart';
import '../l10n/l10n_extensions.dart';
import '../models/question.dart';
import '../services/locale_service.dart';
import '../services/scoring_service.dart';
import '../widgets/likert_scale_selector.dart';
import '../widgets/question_progress_bar.dart';
import 'result_screen.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({
    super.key,
    required this.localeService,
  });

  final LocaleService localeService;

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  final _scoringService = ScoringService();
  final _pageController = PageController();

  List<Question>? _questions;
  final Map<int, int> _answers = {};
  int _currentIndex = 0;
  bool _loading = true;
  String? _error;
  Timer? _nextTimer;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  @override
  void dispose() {
    _nextTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadQuestions() async {
    try {
      final questions = await widget.localeService.questionRepository
          .loadShuffledQuestions(
        languageCode: widget.localeService.languageCode,
      );
      if (!mounted) return;
      setState(() {
        _questions = questions;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = context.l10n.questionsLoadError(e.toString());
        _loading = false;
      });
    }
  }

  void _onAnswerSelected(int index, int value) {
    final question = _questions![index];
    setState(() => _answers[question.id] = value);

    _nextTimer?.cancel();
    if (index == _questions!.length - 1) return;

    _nextTimer = Timer(const Duration(milliseconds: 300), () {
      if (!mounted || _currentIndex != index) return;
      _pageController.nextPage(
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  void _goBack() {
    if (_currentIndex == 0) {
      Navigator.of(context).pop();
      return;
    }
    _pageController.previousPage(
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> _submit() async {
    final questions = _questions;
    if (questions == null || _answers.length != questions.length) return;
    final result = _scoringService.calculate(
      questions: questions,
      answersByQuestionId: _answers,
    );

    final sessionId = await testHistoryService.savePrimary(
      result,
      languageCode: widget.localeService.languageCode,
    );

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => ResultScreen(
          result: result,
          localeService: widget.localeService,
          sessionId: sessionId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_error != null) {
      return Scaffold(body: Center(child: Text(_error!)));
    }

    final questions = _questions!;
    final total = questions.length;
    final progress = (_currentIndex + 1) / total;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: _goBack,
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${_currentIndex + 1} / $total',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                  ),
                  const Spacer(),
                  if (_currentIndex == total - 1)
                    FilledButton(
                      onPressed: _answers.length == total ? _submit : null,
                      child: Text(l10n.viewResult),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              QuestionProgressBar(value: progress),
              const SizedBox(height: 18),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: total,
                  onPageChanged: (index) {
                    setState(() => _currentIndex = index);
                  },
                  itemBuilder: (context, index) {
                    final question = questions[index];
                    final selected = _answers[question.id];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x1A0F172A),
                                  blurRadius: 24,
                                  offset: Offset(0, 12),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                question.text,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontSize: 24),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        LikertScaleSelector(
                          selectedValue: selected,
                          onSelected: (value) => _onAnswerSelected(index, value),
                        ),
                        const SizedBox(height: 10),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
