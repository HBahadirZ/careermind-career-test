import 'dart:async';

import 'package:flutter/material.dart';

import '../app_state.dart';
import '../constants/app_colors.dart';
import '../l10n/l10n_extensions.dart';
import '../models/career_path.dart';
import '../models/riasec_dimension.dart';
import '../models/secondary_question.dart';
import '../services/locale_service.dart';
import '../services/secondary_scoring_service.dart';
import '../widgets/likert_scale_selector.dart';
import '../widgets/question_progress_bar.dart';
import 'secondary_result_screen.dart';

class SecondaryTestScreen extends StatefulWidget {
  const SecondaryTestScreen({
    super.key,
    required this.dominantDimension,
    required this.localeService,
    this.sessionId,
  });

  final RiasecDimension dominantDimension;
  final LocaleService localeService;
  final String? sessionId;

  @override
  State<SecondaryTestScreen> createState() => _SecondaryTestScreenState();
}

class _SecondaryTestScreenState extends State<SecondaryTestScreen> {
  final _scoringService = SecondaryScoringService();
  final _pageController = PageController();

  List<SecondaryQuestion>? _questions;
  List<CareerPath>? _paths;
  final Map<int, int> _answers = {};
  int _currentIndex = 0;
  bool _loading = true;
  String? _error;
  Timer? _nextTimer;
  bool _showIntroOverlay = true;

  @override
  void initState() {
    super.initState();
    _load();
    Future<void>.delayed(const Duration(milliseconds: 1700), () {
      if (!mounted) return;
      setState(() => _showIntroOverlay = false);
    });
  }

  @override
  void dispose() {
    _nextTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final repo = widget.localeService.secondaryQuestionRepository;
      repo.setLanguageCode(widget.localeService.languageCode);
      final paths = await repo.loadPaths(widget.dominantDimension);
      final questions =
          await repo.loadShuffledQuestions(widget.dominantDimension);
      if (!mounted) return;
      setState(() {
        _paths = paths;
        _questions = questions;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = context.l10n.secondaryQuestionsLoadError(e.toString());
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
    final paths = _paths;
    if (questions == null || paths == null || _answers.length != questions.length) {
      return;
    }

    final result = _scoringService.calculate(
      questions: questions,
      paths: paths,
      answersByQuestionId: _answers,
    );

    final sessionId = widget.sessionId;
    if (sessionId != null) {
      await testHistoryService.attachSecondary(
        sessionId,
        dominantDimension: widget.dominantDimension,
        result: result,
      );
    }

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => SecondaryResultScreen(
          dominantDimension: widget.dominantDimension,
          result: result,
          localeService: widget.localeService,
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
      body: Stack(
        children: [
          SafeArea(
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
                          child: Text(l10n.viewRecommendation),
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
                                        ?.copyWith(fontSize: 22),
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
          IgnorePointer(
            ignoring: !_showIntroOverlay,
            child: AnimatedOpacity(
              opacity: _showIntroOverlay ? 1 : 0,
              duration: const Duration(milliseconds: 450),
              curve: Curves.easeInOutCubic,
              child: Container(
                color: const Color(0xCC0F172A),
                child: Center(
                  child: AnimatedScale(
                    scale: _showIntroOverlay ? 1 : 0.96,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOutCubic,
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Text(
                        l10n.secondaryIntro(
                          widget.dominantDimension.displayName(l10n),
                        ),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                            ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
