# Calculator App

A simple yet functional calculator app built with **Flutter** and **Dart**.

## Features

- ✨ Basic arithmetic operations: Addition, Subtraction, Multiplication, Division
- 📊 Percentage calculations
- 🎯 Clean and intuitive UI
- ⚡ Real-time calculations
- 🔧 Delete and Clear functions
- 💯 Support for decimal numbers

## Getting Started

### Prerequisites

Before running this app, make sure you have Flutter installed on your system.

**Install Flutter:**
- Visit [flutter.dev](https://flutter.dev/docs/get-started/install)
- Follow the installation instructions for your operating system (Windows, macOS, or Linux)
- Verify installation by running:
  ```bash
  flutter doctor
  ```

### Installation

1. Navigate to the project directory:
   ```bash
   cd calculator_app
   ```

2. Get dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

### Project Structure

```
calculator_app/
├── lib/
│   └── main.dart           # Main application code
├── test/
│   └── widget_test.dart    # Widget tests
├── pubspec.yaml            # Project dependencies
└── README.md               # This file
```

## How to Use

1. **Numbers**: Tap any number button (0-9) to enter it into the display
2. **Operations**: Tap an operation button (+, -, ×, ÷, %) to select an operation
3. **Calculate**: Tap the equals (=) button to get the result
4. **Decimal**: Tap the decimal (.) button to add decimal points
5. **Delete**: Tap DEL to remove the last digit
6. **Clear**: Tap C to reset the calculator

## Code Highlights

### Calculator Logic

The app uses a straightforward state management approach with `StatefulWidget`:

- **`_onNumberPressed()`**: Handles number input
- **`_onOperationPressed()`**: Manages operation selection and chaining
- **`_onEqualsPressed()`**: Calculates and displays the result
- **`_calculateResult()`**: Performs the mathematical operation
- **`_formatResult()`**: Formats the result for display

### UI Components

- Clean Material Design interface
- Responsive button layout using `Expanded` widgets
- Color-coded buttons for better UX:
  - Red for Clear
  - Orange for Delete
  - Blue for Operations
  - Green for Equals

## Building for Different Platforms

### Android
```bash
flutter build apk
```

### iOS
```bash
flutter build ios
```

### Web
```bash
flutter build web
```

## Dependencies

- `flutter`: SDK
- `cupertino_icons`: iOS-style icons
- `flutter_lints`: Code quality linter

## Future Enhancements

- History of calculations
- More advanced mathematical operations (sin, cos, tan, sqrt, etc.)
- Theme switching (light/dark mode)
- Copy result to clipboard
- Keyboard support

## Author

Built with Flutter & Dart

## License

This project is open source and available under the MIT License.
