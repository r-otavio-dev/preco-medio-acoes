# Preço Médio de Ações

Aplicativo Android desenvolvido com Flutter para calcular como uma nova compra altera o preço médio de uma posição em ações.

## Funcionalidades

- Cálculo do novo preço médio.
- Comparação percentual com o preço médio anterior.
- Resumo do valor investido, nova compra, total de cotas e total investido.
- Validação de quantidades e preços.
- Valores formatados em reais (R$).
- Interface responsiva em Material 3.
- Botão para limpar o formulário e fazer uma nova simulação.

## Fórmula

```text
novo preço médio =
  ((cotas atuais × preço médio atual) + (novas cotas × preço da compra))
  ÷ (cotas atuais + novas cotas)
```

## Tecnologias

- Flutter 3.44
- Dart 3.12
- Material 3
- Android SDK 36

## Executar o projeto

Com Flutter e o ambiente Android configurados, gere os arquivos de plataforma e instale as dependências:

```bash
flutter create . --platforms=android
flutter pub get
flutter run
```

## Testes

```bash
flutter test
```

Os testes cobrem a regra de cálculo e a renderização inicial da interface.

## Gerar o APK

```bash
flutter build apk --release
```

O arquivo será criado em `build/app/outputs/flutter-apk/app-release.apk`.

> Este aplicativo é apenas uma ferramenta de cálculo e não representa recomendação de investimento.
