# DespertaMulher

Aplicativo Flutter de avaliação de risco de violência doméstica, com fluxo de perguntas e cálculo de risco em tempo real.

## Funcionalidades

- Questionário em múltiplas páginas carregado a partir de JSON em `assets/Mock`
- Progresso visual com indicador de pergunta e porcentagem concluída
- Atualização em tempo real de risco com resultado exibido durante o quiz
- Classificação de risco com badge de cor fixa para `Alto`, `Médio` e `Baixo`

## Estrutura do projeto

- `lib/main.dart` - entrada do aplicativo
- `lib/Screens/quiz/quiz_page.dart` - tela principal do questionário
- `lib/Screens/quiz/question_widget.dart` - widget de perguntas e alternativas
- `lib/Screens/result/result_summary_widget.dart` - resumo de riscos e classificação
- `lib/Screens/quiz/quiz_server.dart` - carregamento de dados mock de `assets/Mock`
- `assets/Mock/` - arquivos JSON das páginas de perguntas

## Como executar

1. Instale as dependências:
   ```bash
   flutter pub get
   ```
2. Rode no dispositivo ou emulador:
   ```bash
   flutter run
   ```

## Observações

- O app foi preparado para funcionar com Flutter 3.x e Dart 3.x.
- Caso o Firebase ou outras integrações sejam adicionadas, ajuste o `pubspec.yaml` e a configuração de plataforma.

## Contato

- Repositório: https://github.com/luisacastro-max/DespertaMulher
