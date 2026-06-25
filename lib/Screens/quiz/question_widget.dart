/*
Nome: QuestionWidget
Descrição: classe responsavel por modelar um widget para aprsentar uma questão com pergunta e respostas
Autor: Silvano Malfatti
Data: 13/06/2026
 */

import 'package:flutter/material.dart';
import '../../Models/answer.dart';
import '../../Models/question.dart';

class QuestionWidget extends StatefulWidget {
  final Question question;
  final ValueChanged<Answer>? onChanged;

  const QuestionWidget({super.key, required this.question, this.onChanged});

  @override
  State<QuestionWidget> createState() => _QuestionWidgetState();
}

class _QuestionWidgetState extends State<QuestionWidget> {
  Answer? _selectedAnswer;

  // expose whether this question has been answered
  bool get isAnswered => _selectedAnswer != null;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [_buildAnswersList()],
    );
  }

  void _selectAnswer(Answer answer) {
    setState(() {
      _selectedAnswer = answer;
    });
    widget.onChanged?.call(answer);
  }

  Widget _buildAnswersList() {
    return Column(
      children:
          widget.question.answers
              .map((answer) => _buildAnswerItem(answer))
              .toList()
              .expand((widget) => [widget, const SizedBox(height: 12)])
              .toList()
            ..removeLast(),
    );
  }

  Widget _buildAnswerItem(Answer answer) {
    final isSelected = _selectedAnswer == answer;

    // New visual: subtle highlight only when selected; no heavy borders when not selected.
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: isSelected ? const Color(0xFFF7F2F4) : Colors.white,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _selectAnswer(answer),
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            child: Row(
              children: [
                Transform.scale(
                  scale: 1.15,
                  child: Radio<Answer>(
                    value: answer,
                    groupValue: _selectedAnswer,
                    onChanged: (value) {
                      if (value != null) {
                        _selectAnswer(value);
                      }
                    },
                    // use token color for active
                    activeColor: const Color(0xFF7A2348),
                    fillColor: MaterialStateProperty.resolveWith((states) {
                      if (states.contains(MaterialState.selected)) {
                        return const Color(0xFF7A2348);
                      }
                      return const Color(0xFFC9C7C2);
                    }),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight:
                          isSelected ? FontWeight.w500 : FontWeight.w400,
                      color:
                          isSelected
                              ? const Color(0xFF2C2C2A)
                              : const Color(0xFF5F5E5A),
                      height: 1.4,
                    ),
                    child: Text(answer.title),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
