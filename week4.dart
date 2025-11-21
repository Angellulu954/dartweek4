import 'dart:io';

void main() async {
  // --- 1. String Manipulation ---
  print('--- String Manipulation ---');
  String firstName = 'Alice';
  String lastName = 'Johnson';

  // Concatenation
  String fullName = firstName + ' ' + lastName;
  print('Full Name: $fullName');

  // Interpolation
  int age = 25;
  String info = '$fullName is $age years old.';
  print('Info: $info');

  // Substring
  String sub = fullName.substring(0, 5);
  print('Substring: $sub');

  // Case conversion
  print('Uppercase: ${fullName.toUpperCase()}');
  print('Lowercase: ${fullName.toLowerCase()}');

  // Reverse string
  String reversed = fullName.split('').reversed.join('');
  print('Reversed: $reversed');

  // String length
  print('Length: ${fullName.length}');

  // --- 2. Collections ---
  print('\n--- Collections ---');
  
  // List
  List<String> fruits = ['Apple', 'Banana', 'Cherry'];
  fruits.add('Date');
  fruits.remove('Banana');
  print('List of fruits: $fruits');

  // Set
  Set<String> colors = {'Red', 'Green', 'Blue'};
  colors.add('Red'); // ignored, sets are unique
  print('Set of colors: $colors');

  // Map
  Map<String, int> scores = {'Alice': 90, 'Bob': 85};
  scores['Charlie'] = 92;
  print('Map of scores: $scores');

  // Iterating
  for (var fruit in fruits) print('Fruit: $fruit');
  colors.forEach((color) => print('Color: $color'));
  scores.forEach((name, score) => print('$name scored $score'));

  // --- 3. File Handling ---
  print('\n--- File Handling ---');
  String inputFile = 'input.txt';
  String outputFile = 'output.txt';

  try {
    // Ensure input file exists
    await File(inputFile).writeAsString('Hello, Dart!\nSecond line.');

    // Read content
    String content = await File(inputFile).readAsString();
    print('Read from file: \n$content');

    // Write new content
    await File(outputFile).writeAsString('This is written to a new file.');
    print('Content written to $outputFile');
  } catch (e) {
    print('File error: $e');
  }

  // --- 4. Date and Time ---
  print('\n--- Date and Time ---');
  DateTime now = DateTime.now();
  print('Current date/time: $now');

  // Formatting (basic)
  print('Formatted: ${now.year}-${now.month}-${now.day}');

  // Parsing
  DateTime parsed = DateTime.parse('2025-11-21 10:00:00');
  print('Parsed date: $parsed');

  // Add/subtract
  DateTime tomorrow = now.add(Duration(days: 1));
  DateTime yesterday = now.subtract(Duration(days: 1));
  print('Tomorrow: $tomorrow');
  print('Yesterday: $yesterday');

  // Difference
  Duration diff = parsed.difference(now);
  print('Days until parsed date: ${diff.inDays}');

  // --- 5. Combined Exercise ---
  print('\n--- Combined Exercise ---');
  List<Map<String, dynamic>> logEntries = [];

  stdout.write('Enter a short note: ');
  String? note = stdin.readLineSync();
  if (note != null && note.isNotEmpty) {
    // Manipulate string
    String noteUpper = note.toUpperCase();
    String noteReversed = note.split('').reversed.join('');
    
    // Store in collection with timestamp
    logEntries.add({
      'original': note,
      'upper': noteUpper,
      'reversed': noteReversed,
      'timestamp': DateTime.now(),
    });

    // Save to file
    String logContent = logEntries.map((e) => '${e['timestamp']}: ${e['original']} (UPPER: ${e['upper']}, REVERSED: ${e['reversed']})').join('\n');
    await File('log.txt').writeAsString(logContent);
    print('Entry saved to log.txt');
  }

  print('Log entries: $logEntries');
}
