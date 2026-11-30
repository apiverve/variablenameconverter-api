# Variable Name Converter API - Dart/Flutter Client

Variable Name Converter transforms variable names between different naming conventions including camelCase, snake_case, PascalCase, and kebab-case. Punctuation that cannot appear in an identifier, such as the parentheses in Order Total ($), separates words and is dropped, so spreadsheet headers convert cleanly.

[![pub package](https://img.shields.io/pub/v/apiverve_variablenameconverter.svg)](https://pub.dev/packages/apiverve_variablenameconverter)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Variable Name Converter API](https://apiverve.com/marketplace/variablenameconverter?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_variablenameconverter: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_variablenameconverter/apiverve_variablenameconverter.dart';

void main() async {
  final client = VariablenameconverterClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'variables': myVariableName,another_var_name,SomeClassName,kebab-case-name,CONSTANT_VALUE,
      'to': 'snake_case'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "results": [
      {
        "original": "myVariableName",
        "converted": "my_variable_name"
      },
      {
        "original": "another_var_name",
        "converted": "another_var_name"
      },
      {
        "original": "SomeClassName",
        "converted": "some_class_name"
      },
      {
        "original": "kebab-case-name",
        "converted": "kebab_case_name"
      },
      {
        "original": "CONSTANT_VALUE",
        "converted": "c_o_n_s_t_a_n_t__v_a_l_u_e"
      }
    ],
    "count": 5,
    "targetFormat": "snake_case"
  }
}
```

## API Reference

- **API Home:** [Variable Name Converter API](https://apiverve.com/marketplace/variablenameconverter?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/variablenameconverter](https://docs.apiverve.com/ref/variablenameconverter?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
