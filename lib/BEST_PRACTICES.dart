/// Example file demonstrating best practices for the Theme POC project
library;

import 'package:flutter/material.dart';

/// NAMING CONVENTIONS
/// 
/// Classes, enums, typedefs: UpperCamelCase (PascalCase)
class ExampleWidget extends StatelessWidget {
  const ExampleWidget({super.key});
  
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

/// Variables, functions, parameters: lowerCamelCase
void exampleFunction() {
  final exampleVariable = 'example';
  print(exampleVariable);
}

/// Constants: lowerCamelCase with const
const double exampleSpacing = 16.0;

/// Private members: _prefixed
class _ExamplePrivateClass {}

/// FILES AND FOLDERS
/// 
/// File names: snake_case
/// example_widget.dart, theme_provider.dart
/// 
/// Folder structure:
/// feature-based organization
/// /features/theme/
/// /features/home/

/// WIDGET CONSTRUCTION
/// 
/// 1. Use const constructors when possible
class GoodWidget extends StatelessWidget {
  const GoodWidget({super.key});
  
  @override
  Widget build(BuildContext context) {
    return const Text('Example'); // const when possible
  }
}

/// 2. Extract complex widgets into separate classes
class ComplexScreen extends StatelessWidget {
  const ComplexScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _HeaderSection(), // Extracted for clarity
        _ContentSection(),
        _FooterSection(),
      ],
    );
  }
}

class _HeaderSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class _ContentSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class _FooterSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

/// COMMENTS AND DOCUMENTATION
/// 
/// Use /// for documentation comments
/// Use // for inline comments

/// This class demonstrates proper documentation
/// 
/// It includes:
/// - Clear purpose statement
/// - Usage examples
/// - Parameter descriptions
class DocumentedClass {
  /// Creates a new instance of DocumentedClass
  /// 
  /// The [value] parameter is required and must not be null.
  DocumentedClass(this.value);
  
  /// The main value stored in this class
  final String value;
  
  /// Processes the value and returns a modified version
  /// 
  /// Example:
  /// ```dart
  /// final instance = DocumentedClass('hello');
  /// final result = instance.processValue(); // Returns 'HELLO'
  /// ```
  String processValue() {
    return value.toUpperCase();
  }
}

/// ERROR HANDLING
/// 
/// 1. Use try-catch for operations that might fail
Future<String?> loadData() async {
  try {
    // Simulate data loading
    return 'data';
  } catch (e) {
    // Log error
    debugPrint('Error loading data: $e');
    return null;
  }
}

/// 2. Provide fallback values
String getSafeValue(String? input) {
  return input ?? 'default value';
}

/// STATE MANAGEMENT
/// 
/// 1. Keep state management logic separate from UI
/// 2. Use Provider for dependency injection
/// 3. Use ChangeNotifier for reactive state

/// CODE ORGANIZATION
/// 
/// Order within a class:
/// 1. Static constants
/// 2. Static methods
/// 3. Instance fields
/// 4. Constructors
/// 5. Instance methods
/// 6. Override methods
/// 7. Private methods

class WellOrganizedClass {
  // 1. Static constants
  static const String constantValue = 'value';
  
  // 2. Static methods
  static void staticMethod() {}
  
  // 3. Instance fields
  final String instanceField;
  
  // 4. Constructors
  WellOrganizedClass(this.instanceField);
  
  // 5. Instance methods
  void instanceMethod() {}
  
  // 6. Override methods would go here
  
  // 7. Private methods
  void _privateMethod() {}
}

/// IMMUTABILITY
/// 
/// Prefer immutable classes
class ImmutableExample {
  const ImmutableExample({
    required this.name,
    required this.age,
  });
  
  final String name;
  final int age;
  
  // Return new instance instead of modifying
  ImmutableExample copyWith({String? name, int? age}) {
    return ImmutableExample(
      name: name ?? this.name,
      age: age ?? this.age,
    );
  }
}

/// NULL SAFETY
/// 
/// Use null-aware operators
String? nullableValue;
final safeValue = nullableValue ?? 'default';
final length = nullableValue?.length ?? 0;

/// ASYNC/AWAIT
/// 
/// Use async/await for asynchronous operations
Future<void> asyncExample() async {
  final data = await loadData();
  if (data != null) {
    print(data);
  }
}

/// FORMATTING
/// 
/// - Line length: 80 characters recommended
/// - Indent: 2 spaces
/// - Trailing commas for better formatting
/// - One line break between methods

class FormattingExample {
  void methodOne() {
    final list = [
      'item1',
      'item2',
      'item3', // Trailing comma
    ];
  }
  
  void methodTwo() {
    // Another method
  }
}

/// PERFORMANCE TIPS
/// 
/// 1. Use const constructors
/// 2. Avoid rebuilding entire tree
/// 3. Use keys when needed
/// 4. Lazy load when possible

/// TESTING
/// 
/// Write tests for:
/// - Business logic
/// - Providers
/// - Complex widgets
/// - Utility functions

/// ANTI-PATTERNS TO AVOID
/// 
/// ❌ Don't use global variables
/// ❌ Don't put business logic in widgets
/// ❌ Don't ignore errors
/// ❌ Don't use magic numbers
/// ❌ Don't create god classes
/// 
/// ✅ Use dependency injection
/// ✅ Separate concerns
/// ✅ Handle errors gracefully
/// ✅ Use constants
/// ✅ Keep classes focused

/// BEST PRACTICES SUMMARY
/// 
/// 1. Follow Effective Dart guidelines
/// 2. Use meaningful names
/// 3. Keep methods short and focused
/// 4. Write self-documenting code
/// 5. Add comments for complex logic
/// 6. Use type annotations
/// 7. Handle null safety properly
/// 8. Write tests
/// 9. Keep dependencies updated
/// 10. Review code before committing
