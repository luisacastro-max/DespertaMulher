import 'package:flutter/material.dart';

class Item {
  final String text;
  final double value;

  const Item({required this.text, required this.value});
}

enum OptionCardSelectionMode { single, multiple }

class OptionCardController {
  double _selectedValue = 0;

  final List<double> _selectedValues = [];

  double get selectedValue => _selectedValue;

  List<double> get selectedValues => List.unmodifiable(_selectedValues);

  double get totalValue {
    return _selectedValues.fold(0, (total, value) => total + value);
  }

  void selectSingle(double value) {
    _selectedValue = value;
  }

  void toggleMultiple(double value) {
    if (_selectedValues.contains(value)) {
      _selectedValues.remove(value);
    } else {
      _selectedValues.add(value);
    }
  }

  bool isSelected(double value, OptionCardSelectionMode mode) {
    if (mode == OptionCardSelectionMode.single) {
      return _selectedValue == value;
    }

    return _selectedValues.contains(value);
  }

  void reset() {
    _selectedValue = 0;
    _selectedValues.clear();
  }
}

class OptionCard extends StatefulWidget {
  final String title;

  final List<Item> items;

  final OptionCardController controller;

  final OptionCardSelectionMode selectionMode;

  const OptionCard({
    super.key,
    required this.title,
    required this.items,
    required this.controller,
    required this.selectionMode,
  });

  @override
  State<OptionCard> createState() => _OptionCardState();
}

class _OptionCardState extends State<OptionCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.fromLTRB(0, 20, 20, 20),
      decoration: _buildDecoration(),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 5,
              decoration: const BoxDecoration(
                color: Color(0xFFA13D63),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(4),
                  bottomLeft: Radius.circular(4),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 0, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTitle(),
                    const SizedBox(height: 16),
                    ...widget.items.map(_buildOption),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Decoration _buildDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(4),
        bottomLeft: Radius.circular(4),
        topRight: Radius.circular(16),
        bottomRight: Radius.circular(16),
      ),
      border: Border.all(color: Colors.pink.shade100),
    );
  }

  Widget _buildTitle() {
    return Text(
      widget.title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Color(0xFF3A2A30),
      ),
    );
  }

  Widget _buildOption(Item item) {
    final bool isSelected = widget.controller.isSelected(
      item.value,
      widget.selectionMode,
    );

    return InkWell(
      onTap: () => _onItemPressed(item),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            _buildSelectionIcon(isSelected),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                item.text,
                style: const TextStyle(fontSize: 15, color: Color(0xFF4A4A4A)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionIcon(bool isSelected) {
    if (widget.selectionMode == OptionCardSelectionMode.single) {
      return Icon(
        isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
        color: isSelected ? const Color(0xFF2962FF) : Colors.grey.shade400,
      );
    }

    return Icon(
      isSelected ? Icons.check_box : Icons.check_box_outline_blank,
      color: isSelected ? const Color(0xFF2962FF) : Colors.grey.shade400,
    );
  }

  void _onItemPressed(Item item) {
    setState(() {
      switch (widget.selectionMode) {
        case OptionCardSelectionMode.single:
          widget.controller.selectSingle(item.value);
          break;

        case OptionCardSelectionMode.multiple:
          widget.controller.toggleMultiple(item.value);
          break;
      }
    });
  }
}

class DemoPage extends StatelessWidget {
  DemoPage({super.key});

  final OptionCardController threatController = OptionCardController();

  final OptionCardController aggressionController = OptionCardController();

  final OptionCardController medicalCareController = OptionCardController();

  final OptionCardController sexualViolenceController = OptionCardController();

  final OptionCardController stalkingController = OptionCardController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF4F6),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return SafeArea(
      child: Column(
        children: [
          _buildWarningBanner(),
          _buildStepIndicator(),
          Expanded(child: _buildScrollableContent()),
        ],
      ),
    );
  }

  Widget _buildWarningBanner() {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF6DDE5),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: Text(
            'Atenção: esta análise tem caráter informativo e não substitui a avaliação da rede '
            'de proteção à mulher. Em casos de violência familiar, é indispensável procurar os '
            'serviços especializados. Mesmo que o Risco seja Baixo, ele Existe!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Color(0xFF7A2E45)),
          ),
        ),
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      width: double.infinity,
      color: const Color(0xFFFDF7F8),
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildStepCircle(1, isActive: true),
            _buildStepConnector(),
            _buildStepCircle(2, isActive: false),
            _buildStepConnector(),
            _buildStepCircle(3, isActive: false),
            _buildStepConnector(),
            _buildStepCircle(4, isActive: false),
            _buildStepConnector(),
            _buildStepCircle(5, isActive: false),
          ],
        ),
      ),
    );
  }

  Widget _buildStepCircle(int step, {required bool isActive}) {
    return Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? const Color(0xFFA13D63) : Colors.white,
        border: Border.all(
          color: isActive ? const Color(0xFFA13D63) : Colors.grey.shade300,
          width: 2,
        ),
      ),
      child: Text(
        '$step',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: isActive ? Colors.white : Colors.grey.shade500,
        ),
      ),
    );
  }

  Widget _buildStepConnector() {
    return Container(width: 48, height: 2, color: Colors.grey.shade300);
  }

  Widget _buildScrollableContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: Column(
            children: [
              _buildThreatQuestion(),
              _buildAggressionQuestion(),
              _buildMedicalCareQuestion(),
              _buildSexualViolenceQuestion(),
              _buildStalkingQuestion(),
              const SizedBox(height: 8),
              _buildNextButton(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThreatQuestion() {
    return OptionCard(
      title:
          'O(A) agressor(a) já ameaçou você ou algum familiar com a finalidade de atingi-la?',
      controller: threatController,
      selectionMode: OptionCardSelectionMode.single,
      items: const [
        Item(text: 'Sim, utilizando arma de fogo', value: 10),
        Item(text: 'Sim, utilizando faca', value: 20),
        Item(text: 'Sim, de outra forma', value: 30),
        Item(text: 'Não', value: 0),
      ],
    );
  }

  Widget _buildAggressionQuestion() {
    return OptionCard(
      title:
          'O(A) agressor(a) já praticou alguma(s) dessas agressões físicas contra você?',
      controller: aggressionController,
      selectionMode: OptionCardSelectionMode.multiple,
      items: const [
        Item(text: 'Afogamento', value: 10),
        Item(text: 'Chute', value: 20),
        Item(text: 'Empurrão', value: 30),
        Item(text: 'Enforcamento', value: 40),
        Item(text: 'Estrangulamento', value: 50),
        Item(text: 'Facada', value: 60),
        Item(text: 'Não', value: 0),
        Item(text: 'Outra', value: 5),
        Item(text: 'Paulada', value: 35),
        Item(text: 'Puxão de cabelo', value: 15),
        Item(text: 'Queimadura', value: 70),
        Item(text: 'Soco', value: 25),
        Item(text: 'Sufocamento', value: 45),
        Item(text: 'Tapa', value: 12),
        Item(text: 'Tiro', value: 100),
      ],
    );
  }

  Widget _buildMedicalCareQuestion() {
    return OptionCard(
      title:
          'Você necessitou de atendimento médico e/ou internação após algumas dessas agressões?',
      controller: medicalCareController,
      selectionMode: OptionCardSelectionMode.single,
      items: const [
        Item(text: 'Sim, Atendimento Médico', value: 10),
        Item(text: 'Sim, Internação', value: 20),
        Item(text: 'Não', value: 0),
      ],
    );
  }

  Widget _buildSexualViolenceQuestion() {
    return OptionCard(
      title:
          'O(A) agressor(a) já obrigou você a ter relações sexuais ou praticar atos sexuais contra a sua vontade?',
      controller: sexualViolenceController,
      selectionMode: OptionCardSelectionMode.single,
      items: const [
        Item(text: 'Sim', value: 20),
        Item(text: 'Não sei', value: 10),
        Item(text: 'Não', value: 0),
      ],
    );
  }

  Widget _buildStalkingQuestion() {
    return OptionCard(
      title:
          'O(A) agressor(a) persegue você, demonstra ciúme excessivo, tenta controlar sua vida e as coisas que você faz? '
          '(aonde você vai, com quem conversa, o tipo de roupa que usa etc.)',
      controller: stalkingController,
      selectionMode: OptionCardSelectionMode.single,
      items: const [
        Item(text: 'Sim', value: 20),
        Item(text: 'Não', value: 0),
        Item(text: 'Não sei', value: 10),
      ],
    );
  }

  Widget _buildNextButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _showResults,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFA13D63),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Próximo',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.arrow_forward, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }

  void _showResults() {
    debugPrint('Pergunta 1: ${threatController.selectedValue}');

    debugPrint('Pergunta 2: ${aggressionController.selectedValues}');

    debugPrint('Total pergunta 2: ${aggressionController.totalValue}');

    debugPrint('Pergunta 3: ${medicalCareController.selectedValue}');

    debugPrint('Pergunta 4: ${sexualViolenceController.selectedValue}');

    debugPrint('Pergunta 5: ${stalkingController.selectedValue}');
  }
}
