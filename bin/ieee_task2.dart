import 'dart:io';

void main() {
  print("\n[Task 1: Even Numbers up to 100]");
  printEvenNumbers();

  print("\n[Task 2: Multiplication Table]");
  multiplication();

  print("\n[Task 3: Max and Min (User Input)]");
  checkMaxMinInputUser();

  print("\n[Task 4: Prime Number Checker]");
  isPrime();

  print("\n[Task 5: Average Calculator]");
  calculateAverage();
}

int? readInt() {
  String? input = stdin.readLineSync();
  if (input == null || input.isEmpty) return null;
  return int.tryParse(input);
}

void printEvenNumbers() {
  print("--- List of Even Numbers (1-100) ---");
  for (int i = 1; i <= 100; i++) {
    if (i % 2 == 0) print("Even number: $i");
  }
}

void multiplication() {
  int? number;
  while (true) {
    stdout.write("Enter a positive number: ");
    number = readInt();
    if (number != null && number > 0) break;
    print("Invalid input! Please enter a valid positive number.");
  }

  print("Multiples of $number less than 100:");
  for (int i = 1; i * number < 100; i++) {
    print("$number * $i = ${i * number}");
  }
}

void checkMaxMinInputUser() {
  stdout.write("How many numbers to compare? ");
  int? length = readInt();
  if (length == null || length <= 0) {
    print("Invalid count.");
    return;
  }

  List<int> nums = [];
  for (int i = 0; i < length; i++) {
    stdout.write("Enter number ${i + 1}: ");
    int? val = readInt();
    if (val != null) nums.add(val);
  }

  if (nums.isNotEmpty) {
    int max = nums[0];
    int min = nums[0];
    for (var n in nums) {
      if (n > max) max = n;
      if (n < min) min = n;
    }
    print("\n Max: $max, Min: $min");
  }
}

void calculateAverage() {
  stdout.write("How many numbers for average? ");
  int? length = readInt();
  if (length == null || length <= 0) {
    print("Cannot calculate average for 0 items.");
    return;
  }

  int sum = 0;
  for (int i = 0; i < length; i++) {
    stdout.write("Enter number ${i + 1}: ");
    int? val = readInt();
    if (val != null) sum += val;
  }

  print("Average value is: ${(sum / length).toStringAsFixed(2)}");
}

void isPrime() {
  stdout.write("Enter number to check prime: ");
  int? number = readInt();
  if (number == null) return;

  if (number < 2) {
    print("$number is NOT Prime");
    return;
  }

  int count = 0;
  for (int i = 1; i <= number; i++) {
    if (number % i == 0) count++;
  }
  print(count == 2 ? "$number is Prime" : "$number is NOT Prime");
}