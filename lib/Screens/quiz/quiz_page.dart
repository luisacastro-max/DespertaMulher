/*
Nome: QuizPage
Descrição: classe responsavel por modelar um widget para aprsentar na tela com diversas questões
Autor: Silvano Malfatti
Data: 13/06/2026
 */

import 'package:flutter/material.dart';
import '../../Models/question.dart';
import '../../common/app_routes.dart';
import 'question_widget.dart';
import 'quiz_server.dart';
import '../result/result_summary_widget.dart';

const Color headerGradientStart = Color(0xFF9C2D5A);
const Color headerGradientEnd = Color(0xFF6B2D5C);
const Color questionBorderColor = Color(0xFFF0D7E3);
const Color warningBackground = Color(0xFFF8E7EE);
const Color warningBorder = Color(0xFFE5C2D1);
const Color stepInactiveColor = Color(0xFFF4D5E1);
const Color stepTextActive = Color(0xFF9C2D5A);
const Color actionColor = Color(0xFF9C2D5A);

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final QuizServer _server = QuizServer();

  bool _isLoading = true;
  bool _isPageLoading = false;

  int _currentPage = 1;
  int _lastPage = 1;

  int _totalScore = 0;
  int _totalQuestions = 0;
  int _previousPagesScore = 0;
  final List<int> _selectedScores = [];
  final Set<String> _answeredKeys = {};

  final List<Question> _questions = [];

  @override
  void initState() {
    super.initState();

    _loadPage(1);
  }

  // =========================
  // LOAD PAGE
  // =========================
  Future<void> _loadPage(int page) async {
    setState(() {
      _isPageLoading = true;
    });

    final result = await _server.fetchQuestions(page);

    if (!mounted) return;

    setState(() {
      _currentPage = result.page;
      _lastPage = result.lastPage;
      _totalQuestions += result.questions.length;

      _questions
        ..clear()
        ..addAll(result.questions);

      _selectedScores
        ..clear()
        ..addAll(List.filled(result.questions.length, 0));

      _totalScore = _previousPagesScore;
      _isLoading = false;
      _isPageLoading = false;
    });
  }

  // =========================
  // SCORE UPDATE
  // =========================
  void _updateAnswerScore(int index, int score) {
    setState(() {
      // mark this question as answered (unique per page + index)
      final key = '$_currentPage\_$index';
      if (!_answeredKeys.contains(key)) {
        _answeredKeys.add(key);
      }

      _selectedScores[index] = score;
      final currentPageTotal = _selectedScores.fold(
        0,
        (sum, value) => sum + value,
      );
      _totalScore = _previousPagesScore + currentPageTotal;
    });
  }

  double get _progressFraction {
    if (_totalQuestions == 0) return 0.0;
    return _answeredKeys.length / _totalQuestions;
  }

  int get _answeredCount => _answeredKeys.length;

  // =========================
  // NAV RESULT
  // =========================
  void _onShowResult() {
    final maxScore = _totalQuestions * 3;

    Navigator.pushNamed(
      context,
      AppRoutes.resultPage,
      arguments: {'totalScore': _totalScore, 'maxScore': maxScore},
    );
  }

  RiskResultData get _riskResultData {
    final maxScore = _totalQuestions * 3;
    return RiskResultData(totalScore: _totalScore, maxScore: maxScore);
  }

  // =========================
  // BUILD HEADER
  // =========================
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [headerGradientStart, headerGradientEnd],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        children: [
          const Text(
            'Análise de Risco - ARPAX',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Formulário Nacional de Avaliação de Risco - FONAR\nViolência Doméstica e Familiar Contra a Mulher',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.white70, height: 1.4),
          ),
          const SizedBox(height: 16),
          // Step indicators (1-5)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_lastPage, (index) {
              final stepNumber = index + 1;
              final isActive = stepNumber == _currentPage;
              final isCompleted = stepNumber < _currentPage;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        isActive || isCompleted
                            ? Colors.white
                            : stepInactiveColor,
                  ),
                  child: Center(
                    child: Text(
                      stepNumber.toString(),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color:
                            isActive || isCompleted
                                ? stepTextActive
                                : stepTextActive.withOpacity(0.7),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  // =========================
  // BUILD WARNING BOX
  // =========================
  Widget _buildWarningBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      decoration: BoxDecoration(
        color: warningBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: warningBorder),
      ),
      child: const Text(
        'Atenção: esta análise tem caráter informativo e não substitui a avaliação da rede de proteção à mulher. Em casos de violência familiar, é indispensável procurar os serviços especializados. Mesmo que o Risco seja Baixo, ele Existe!',
        style: TextStyle(fontSize: 14, color: Color(0xFF6B2D5C), height: 1.5),
        textAlign: TextAlign.justify,
      ),
    );
  }

  // Progress indicator below header
  Widget _buildProgressBar() {
    final fraction = _progressFraction.clamp(0.0, 1.0);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Pergunta ${_answeredCount + 1} de ${_totalQuestions == 0 ? 1 : _totalQuestions}',
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
              Text(
                '${(fraction * 100).clamp(0, 100).toStringAsFixed(0)}%',
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              return Container(
                width: double.infinity,
                height: 6,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFDFE7),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: width * fraction,
                    height: 6,
                    decoration: BoxDecoration(
                      color: const Color(0xFF7A2348),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // =========================
  // BUILD
  // =========================
  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final isLastPage = _currentPage == _lastPage;

    return Scaffold(
      backgroundColor: const Color(0xFFFBF4F6),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              children: [
                _buildHeader(),
                _buildProgressBar(),
                const SizedBox(height: 16),
                _buildWarningBox(),
                const SizedBox(height: 20),
                // Questions
                ...List.generate(_questions.length, (index) {
                  final question = _questions[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: questionBorderColor,
                          width: 1.4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF000000).withOpacity(0.04),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 24,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Q${index + 1}) ${question.title}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 16),
                          QuestionWidget(
                            key: ValueKey('${_currentPage}_$index'),
                            question: question,
                            onChanged: (answer) {
                              _updateAnswerScore(index, answer.score);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 8),
                // Button area
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: actionColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 4,
                          ),
                          onPressed:
                              _isPageLoading
                                  ? null
                                  : () {
                                    if (isLastPage) {
                                      _onShowResult();
                                    } else {
                                      _previousPagesScore = _totalScore;
                                      _loadPage(_currentPage + 1);
                                    }
                                  },
                          child: Text(
                            isLastPage ? 'Ver resultado' : 'Próxima →',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      if (_isPageLoading)
                        const Padding(
                          padding: EdgeInsets.only(top: 12),
                          child: CircularProgressIndicator(),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: ResultSummaryCard(data: _riskResultData),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
