
/*
Nome: QuizResult
Descrição: classe responsável pela tela de resultados
Autor: Silvano Malfatti
Data: 13/06/2026
 */

import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;

    final int totalScore = arguments?['totalScore'] as int? ?? 0;
    final int maxScore = arguments?['maxScore'] as int? ?? 0;
    final int vulnerabilityLevel = maxScore - totalScore;
    final double normalized = maxScore > 0 ? vulnerabilityLevel / maxScore : 0;

    final int threatLevel = (normalized * 100).round();
    final int riskLevel = (normalized * 10).round();
    final String riskClassification = normalized < 0.33
        ? 'Baixo'
        : normalized < 0.66
            ? 'Médio'
            : 'Alto';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 860),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Resultados da sua avaliação',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                _buildResultRow('Seu Nível de Vulnerabilidade é:', vulnerabilityLevel.toString()),
                const SizedBox(height: 16),
                _buildResultRow('Seu Nível de Ameaça é:', '$threatLevel'),
                const SizedBox(height: 16),
                _buildResultRow('Seu Grau de Risco é:', '$riskLevel'),
                const SizedBox(height: 16),
                _buildResultRow('Sua Classificação de Risco é:', riskClassification),
                const SizedBox(height: 32),
                const Text(
                  'Atenção: esses valores são calculados a partir dos pesos das respostas do questionário.',
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}