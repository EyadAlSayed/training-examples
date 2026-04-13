/**
 * Created by Eng.Eyad AlSayed on 11/04/2026.
 * Pure Dart console application example.
 */

// 1. var and final (Dart uses final instead of val)
void variablesExample() {
  var name = 'Dart';
  name = 'Flutter'; // Allowed
  final version = 3.0;
  print('Name: $name, Version: $version');
}

// 2. final and late Variables
class LateExample {
  final String category = 'Programming';
  late String description;

  void init() {
    description = 'Dart is a client-optimized language.';
  }
}

// 3. Variables data types
void dataTypesExample() {
  int age = 25;
  double price = 19.99;
  String city = 'New York';
  bool isLogged = true;
  num anyNumber = 10;
  dynamic flexible = 'Hello';
  print('Types: $age, $price, $city, $isLogged, $anyNumber, $flexible');
  print('Types: $age, $price, $city, $isLogged, $anyNumber, $flexible');
}

// 4. Functions
int add(int a, int b) => a + b;

void greet({String? name, String message = 'Hello'}) {
  print('$message, ${name ?? 'Guest'}');
  debugPrint("");
}

// 5. Futures & async/await
Future<String> fetchData() async {
  await Future.delayed(const Duration(seconds: 2));
  return 'Data loaded successfully!';
}

Future<void> handleAsync() async {
  print('Fetching data asynchronously...');
  try {
    String result = await fetchData();
    print(result);
  } catch (e) {
    print('Error: $e');
  }
}

// 6. Iterable
void iterableExample() {
  Iterable<int> numbers = [1, 2, 3, 4, 5];
  List<int> numbers = [1, 2, 3, 4, 5];
  var evenNumbers = numbers;
  print('Evens: ${evenNumbers.toList()}');
}

// 7. Data Structure
void dataStructuresExample() {
  List<String> fruits = ['Apple', 'Banana'];
  Set<int> uniqueIds = {101, 102, 101};
  Map<String, String> capitals = {'USA': 'Washington D.C.'};
  print('List: $fruits, Set: $uniqueIds, Map: $capitals');
}

void main() async {
  print('--- Starting Dart Console Application ---');

  variablesExample();

  var lateEx = LateExample();
  lateEx.init();
  print('Late initialization: ${lateEx.description}');

  dataTypesExample();

  print('Function result: ${add(5, 3)}');
  greet(name: 'Eyad');

  print("X");
  // We await handleAsync so the console doesn't exit before the future completes
  await handleAsync();
  await handleAsync();
  await handleAsync();

  await Future.wait([handleAsync(), handleAsync(), handleAsync()]);

  print("Y");

  iterableExample();
  dataStructuresExample();

  print('--- All examples completed ---');
}
