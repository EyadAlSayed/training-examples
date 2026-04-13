# Dart Fundamentals Example

This file provides a comprehensive overview of the core Dart language features.

## Topics Covered

### 1. Variables and Constants
- **`var`**: Demonstrates type inference and reassignment.
- **`final`**: Variables that can only be set once (equivalent to `val` in other languages).
- **`late`**: Late initialization for non-nullable variables that are set after declaration.

### 2. Data Types
- Primitive types: `int`, `double`, `String`, `bool`.
- Generic types: `num` (can be int or double).
- `dynamic`: For variables whose type can change at runtime.

### 3. Functions
- Standard function syntax.
- **Arrow functions** (`=>`): Shorthand for single-expression functions.
- **Optional Named Parameters**: Using `{}` and `required` or default values.

### 4. Asynchrony
- **`Future`**: Representing a potential value or error that will be available in the future.
- **`async` / `await`**: Modern syntax for handling asynchronous operations sequentially.

### 5. Collections
- **`Iterable`**: Filtering (`where`) and transformation (`map`).
- **`List`**: Ordered collections.
- **`Set`**: Unordered collections of unique items.
- **`Map`**: Key-Value pairs.

## How to Run
```bash
dart lib/dart_examples.dart
```
