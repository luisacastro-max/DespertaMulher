import 'package:flutter/material.dart';

class RiskResultData {
  final int totalScore;
  final int maxScore;

  const RiskResultData({required this.totalScore, required this.maxScore});

  int get vulnerabilityLevel => maxScore - totalScore;
  double get normalized => maxScore > 0 ? vulnerabilityLevel / maxScore : 0;
  int get threatLevel => (normalized * 100).round();
  int get riskLevel => (normalized * 10).round();
  String get riskClassification =>
      normalized < 0.33
          ? 'Baixo'
          : normalized < 0.66
          ? 'Médio'
          : 'Alto';
}

class ResultSummaryCard extends StatelessWidget {
  final RiskResultData data;

  const ResultSummaryCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF2D7E0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFC6B0BC).withOpacity(0.12),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAnimatedRow(
            'Seu Nível de Vulnerabilidade é:',
            '${data.vulnerabilityLevel.toStringAsFixed(2)}%',
          ),
          const SizedBox(height: 16),
          _buildAnimatedRow(
            'Seu Nível de Ameaça é:',
            '${data.threatLevel.toStringAsFixed(2)}%',
          ),
          const SizedBox(height: 16),
          _buildAnimatedRow(
            'Seu Grau de Risco é:',
            '${data.riskLevel.toStringAsFixed(2)}%',
          ),
          const SizedBox(height: 16),
          _buildAnimatedBadge(
            'Sua Classificação de Risco é:',
            data.riskClassification,
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          transitionBuilder: (child, animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: Text(
            value,
            key: ValueKey<String>(value),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  Widget _buildAnimatedBadge(String label, String value) {
    final badgeStyle = _badgeStyle(value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          transitionBuilder: (child, animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: Container(
            key: ValueKey<String>(value),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: badgeStyle.backgroundColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: badgeStyle.borderColor),
            ),
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: badgeStyle.textColor,
              ),
            ),
          ),
        ),
      ],
    );
  }

  _BadgeStyle _badgeStyle(String value) {
    final normalized = value.toLowerCase();

    if (normalized.contains('alto')) {
      return const _BadgeStyle(
        backgroundColor: Color(0xFFFCE8E6),
        textColor: Color(0xFFC62828),
        borderColor: Color(0xFFC62828),
      );
    }

    if (normalized.contains('médio') ||
        normalized.contains('medio') ||
        normalized.contains('moderado')) {
      return const _BadgeStyle(
        backgroundColor: Color(0xFFFFF4D6),
        textColor: Color(0xFF92722A),
        borderColor: Color(0xFF92722A),
      );
    }

    return const _BadgeStyle(
      backgroundColor: Color(0xFFE3F2E1),
      textColor: Color(0xFF2E7D32),
      borderColor: Color(0xFF2E7D32),
    );
  }
}

class _BadgeStyle {
  final Color backgroundColor;
  final Color textColor;
  final Color borderColor;

  const _BadgeStyle({
    required this.backgroundColor,
    required this.textColor,
    required this.borderColor,
  });
}
